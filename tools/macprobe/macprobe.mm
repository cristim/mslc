// Black-box probe of Apple's Metal compiler and GPU through the public API: diagnostics, reflection, results.
// Usage: macprobe <cases dir>. Every case and math mode runs in its own process with a timeout.
// The tool prepends metal_stdlib and "using namespace metal" to each case. Directives follow "//!", split by ";":
//   modes safe|relaxed|fast ...   std M.m   entry NAME   grid N [group]   names NAME ...   draw msaa
//   buffer IDX TYPE COUNT [values, repeated to fill COUNT]; every buffer is printed after the run
//   texture IDX 1d|1darray|2d|cube|cubearray FMT W H LEN MIPS zero|iota     alias IDX SRC [LEVEL COUNT]
//   dump IDX     encoder BUFIDX data|tex|depth|tbuf|sam|ptr:ID ...
#import <Foundation/Foundation.h>
#import <Metal/Metal.h>
#include <signal.h>
#include <spawn.h>
#include <sys/wait.h>
#include <unistd.h>
extern char **environ;
static id<MTLDevice> dev;
static const char *kPrelude = "#include <metal_stdlib>\nusing namespace metal;\n#line 1\n";
static NSString *typeName(MTLDataType t) {
#define N(x) case MTLDataType##x: return @#x;
#define V(x) N(x) N(x##2) N(x##3) N(x##4)
    switch (t) {
        N(None) N(Struct) N(Array) N(Texture) N(Sampler) N(Pointer) V(Float) V(Half) V(Int) V(UInt) V(Short) V(UShort)
        V(Char) V(UChar) V(Bool) V(Long) V(ULong) N(Float2x2) N(Float3x3) N(Float4x4)
        default: return [NSString stringWithFormat:@"type%lu", (unsigned long)t];
    }
}
static void finish(id<MTLCommandBuffer> cb) {
    [cb commit];
    [cb waitUntilCompleted];
    if (cb.error) printf("  GPU error: %s\n", cb.error.localizedDescription.UTF8String);
}
static void members(MTLStructType *st, MTLArrayType *at, int depth) {
    if (depth > 5) return;
    for (MTLStructMember *m in st.members) {
        printf("%*smember %s offset=%lu type=%s id=%lu\n", depth * 2, "", m.name.UTF8String, (unsigned long)m.offset,
               typeName(m.dataType).UTF8String, (unsigned long)m.argumentIndex);
        members(m.structType, m.arrayType, depth + 1);
    }
    if (at) {
        printf("%*sarray length=%lu stride=%lu element=%s\n", depth * 2, "", (unsigned long)at.arrayLength,
               (unsigned long)at.stride, typeName(at.elementType).UTF8String);
        members(at.elementStructType, at.elementArrayType, depth + 1);
    }
}
static void reflect(NSArray<id<MTLBinding>> *list) {
    for (id<MTLBinding> b in list) {
        printf("  binding %s index=%lu type=%ld access=%ld used=%d", b.name.UTF8String, (unsigned long)b.index,
               (long)b.type, (long)b.access, (int)b.used);
        if (b.type == MTLBindingTypeBuffer) {
            id<MTLBufferBinding> bb = (id<MTLBufferBinding>)b;
            printf(" (buffer) dataSize=%lu alignment=%lu dataType=%s\n", (unsigned long)bb.bufferDataSize,
                   (unsigned long)bb.bufferAlignment, typeName(bb.bufferDataType).UTF8String);
            members(bb.bufferStructType, nil, 2);
            MTLPointerType *p = bb.bufferPointerType;
            if (p) {
                printf("    pointer element=%s dataSize=%lu alignment=%lu argumentBuffer=%d\n", typeName(p.elementType).UTF8String,
                       (unsigned long)p.dataSize, (unsigned long)p.alignment, (int)p.elementIsArgumentBuffer);
                members(p.elementStructType, p.elementArrayType, 3);
            }
        } else if (b.type == MTLBindingTypeTexture) {
            id<MTLTextureBinding> tb = (id<MTLTextureBinding>)b;
            printf(" (texture) textureType=%lu data=%s arrayLength=%lu\n", (unsigned long)tb.textureType,
                   typeName(tb.textureDataType).UTF8String, (unsigned long)tb.arrayLength);
        } else if (b.type == MTLBindingTypeThreadgroupMemory) {
            id<MTLThreadgroupBinding> tg = (id<MTLThreadgroupBinding>)b;
            printf(" (threadgroup) size=%lu alignment=%lu\n", (unsigned long)tg.threadgroupMemoryDataSize,
                   (unsigned long)tg.threadgroupMemoryAlignment);
        } else printf("\n");
    }
}
// Buffer element types: name, size, kind (f float, i signed, u unsigned).
struct Scalar { const char *name; int size; char kind; };
static const Scalar kScalars[] = {{"float", 4, 'f'}, {"half", 2, 'f'}, {"int", 4, 'i'}, {"uint", 4, 'u'}, {"short", 2, 'i'},
    {"ushort", 2, 'u'}, {"long", 8, 'i'}, {"ulong", 8, 'u'}, {"uchar", 1, 'u'}};
static const Scalar &scalar(NSString *n) {
    for (const Scalar &s : kScalars) if ([n isEqual:@(s.name)]) return s;
    printf("bad directive type %s\n", n.UTF8String); exit(3);
}
static void store(void *p, const Scalar &s, const char *v) {
    if (s.kind == 'f') {
        if (s.size == 4) *(float *)p = strtof(v, NULL); else *(__fp16 *)p = (__fp16)strtof(v, NULL);
    } else {
        unsigned long long x = s.kind == 'i' ? (unsigned long long)strtoll(v, NULL, 0) : strtoull(v, NULL, 0);
        memcpy(p, &x, s.size);
    }
}
static void show(const void *p, NSUInteger count, const Scalar &s) {
    for (NSUInteger i = 0; i < count; i++) {
        const char *q = (const char *)p + i * s.size;
        unsigned long long u = 0;
        memcpy(&u, q, s.size);
        if (i % 8 == 0) printf("\n    [%lu]", (unsigned long)i);
        printf(" %0*llx=", s.size * 2, u);
        if (s.kind == 'f') printf("%.9g", s.size == 4 ? *(const float *)q : (float)*(const __fp16 *)q);
        else if (s.kind == 'u') printf("%llu", u);
        else printf("%lld", s.size == 2 ? (long long)(int16_t)u : s.size == 4 ? (long long)(int32_t)u : (long long)u);
    }
    printf("\n");
}
static id<MTLTexture> makeTexture(NSArray *w) {
    NSDictionary *kinds = @{@"1d": @(MTLTextureType1D), @"1darray": @(MTLTextureType1DArray), @"2d": @(MTLTextureType2D),
        @"cube": @(MTLTextureTypeCube), @"cubearray": @(MTLTextureTypeCubeArray)};
    NSDictionary *formats = @{@"rgba8unorm": @(MTLPixelFormatRGBA8Unorm), @"r32float": @(MTLPixelFormatR32Float),
        @"r32uint": @(MTLPixelFormatR32Uint)};
    MTLTextureDescriptor *d = [MTLTextureDescriptor new];
    d.textureType = (MTLTextureType)[kinds[w[2]] unsignedIntegerValue];
    d.pixelFormat = (MTLPixelFormat)[formats[w[3]] unsignedIntegerValue];
    d.width = [w[4] integerValue];
    d.height = [w[5] integerValue];
    d.arrayLength = [w[6] integerValue];
    d.mipmapLevelCount = [w[7] integerValue];
    d.usage = MTLTextureUsageShaderRead | MTLTextureUsageShaderWrite;
    if (d.pixelFormat == MTLPixelFormatR32Uint) d.usage |= MTLTextureUsageShaderAtomic;
    d.storageMode = MTLStorageModeShared;
    id<MTLTexture> t = [dev newTextureWithDescriptor:d];
    NSUInteger n = d.width * d.height, slices = d.arrayLength * ([w[2] hasPrefix:@"cube"] ? 6 : 1);
    NSMutableData *texels = [NSMutableData dataWithLength:n * 4];
    BOOL oneD = [w[2] hasPrefix:@"1d"];
    for (NSUInteger s = 0; s < slices; s++) {
        for (NSUInteger i = 0; i < n && [w[8] isEqual:@"iota"]; i++) {
            if (d.pixelFormat == MTLPixelFormatR32Float) ((float *)texels.mutableBytes)[i] = s * n + i;
            else ((uint32_t *)texels.mutableBytes)[i] = (uint32_t)(s * n + i);
        }
        [t replaceRegion:MTLRegionMake2D(0, 0, d.width, d.height) mipmapLevel:0 slice:s withBytes:texels.bytes
             bytesPerRow:oneD ? 0 : d.width * 4 bytesPerImage:0];
    }
    return t;
}
static void dumpTexture(id<MTLTexture> t) {
    BOOL cube = t.textureType == MTLTextureTypeCube || t.textureType == MTLTextureTypeCubeArray;
    NSUInteger n = t.width * t.height, slices = t.arrayLength * (cube ? 6 : 1);
    NSMutableData *out = [NSMutableData dataWithLength:n * slices * 4];
    for (NSUInteger s = 0; s < slices; s++)
        [t getBytes:(char *)out.mutableBytes + s * n * 4 bytesPerRow:t.width * 4 bytesPerImage:0
         fromRegion:MTLRegionMake2D(0, 0, t.width, t.height) mipmapLevel:0 slice:s];
    printf("  texture texels (slice major):");
    show(out.bytes, n * slices, scalar(t.pixelFormat == MTLPixelFormatR32Float ? @"float" : @"uint"));
}
// Argument encoder: each item is encoded alone into element 0 and element 1 of a zeroed buffer, so the
// offset the encoder wrote shows the member's place and the array stride.
static void encodeItems(id<MTLFunction> fn, NSUInteger index, NSArray *items) {
    id<MTLArgumentEncoder> enc = [fn newArgumentEncoderWithBufferIndex:index];
    if (!enc) { printf("  argument encoder: nil\n"); return; }
    NSUInteger len = enc.encodedLength;
    printf("  argument encoder encodedLength=%lu alignment=%lu\n", (unsigned long)len, (unsigned long)enc.alignment);
    MTLTextureDescriptor *td = [MTLTextureDescriptor texture2DDescriptorWithPixelFormat:MTLPixelFormatRGBA32Float width:4 height:4 mipmapped:NO];
    id<MTLTexture> tex = [dev newTextureWithDescriptor:td];
    td.pixelFormat = MTLPixelFormatDepth32Float;
    td.storageMode = MTLStorageModePrivate;
    id<MTLTexture> depth = [dev newTextureWithDescriptor:td];
    id<MTLBuffer> data = [dev newBufferWithLength:256 options:0];
    id<MTLTexture> tbuf = [data newTextureWithDescriptor:[MTLTextureDescriptor textureBufferDescriptorWithPixelFormat:MTLPixelFormatRGBA32Float
        width:16 resourceOptions:MTLResourceStorageModeShared usage:MTLTextureUsageShaderRead] offset:0 bytesPerRow:256];
    MTLSamplerDescriptor *sd = [MTLSamplerDescriptor new];
    sd.supportArgumentBuffers = YES;
    id<MTLSamplerState> sam = [dev newSamplerStateWithDescriptor:sd];
    for (NSString *item in items) {
        NSArray *p = [item componentsSeparatedByString:@":"];
        NSString *kind = p[0];
        NSUInteger ident = [p[1] integerValue];
        for (NSUInteger element = 0; element < 2; element++) {
            id<MTLBuffer> b = [dev newBufferWithLength:len * 3 + 256 options:0];
            memset(b.contents, 0, b.length);
            printf("  %s element %lu:", item.UTF8String, (unsigned long)element);
            [enc setArgumentBuffer:b startOffset:0 arrayElement:element];
            uint64_t expect = 0;
            if ([kind isEqual:@"data"]) {
                char *at = (char *)[enc constantDataAtIndex:ident];
                if (at) printf(" offset=%ld\n", (long)(at - (char *)b.contents)); else printf(" nil\n");
                continue;
            } else if ([kind isEqual:@"ptr"]) {
                [enc setBuffer:data offset:16 atIndex:ident];
                expect = data.gpuAddress + 16;
            } else if ([kind isEqual:@"sam"]) {
                [enc setSamplerState:sam atIndex:ident];
                expect = sam.gpuResourceID._impl;
            } else {
                id<MTLTexture> t = [kind isEqual:@"depth"] ? depth : [kind isEqual:@"tbuf"] ? tbuf : tex;
                [enc setTexture:t atIndex:ident];
                expect = t.gpuResourceID._impl;
            }
            const uint64_t *words = (const uint64_t *)b.contents;
            for (NSUInteger i = 0; i < b.length / 8; i++)
                if (words[i]) printf(" offset=%lu value=%llx equals-id-or-address=%d", (unsigned long)(i * 8),
                                     (unsigned long long)words[i], (int)(words[i] == expect));
            printf("\n");
        }
    }
}
// One triangle tilted in depth into a 4x multisampled target; kernel "rd" reads the samples back.
static void drawMsaa(id<MTLLibrary> lib) {
    NSError *e = nil;
    MTLRenderPipelineDescriptor *pd = [MTLRenderPipelineDescriptor new];
    pd.vertexFunction = [lib newFunctionWithName:@"v"];
    pd.fragmentFunction = [lib newFunctionWithName:@"c"];
    pd.colorAttachments[0].pixelFormat = MTLPixelFormatRGBA32Float;
    pd.rasterSampleCount = 4;
    id<MTLRenderPipelineState> render = [dev newRenderPipelineStateWithDescriptor:pd error:&e];
    id<MTLComputePipelineState> read = [dev newComputePipelineStateWithFunction:[lib newFunctionWithName:@"rd"] error:&e];
    if (!render || !read) { printf("  pipeline failed: %s\n", e.localizedDescription.UTF8String); return; }
    MTLTextureDescriptor *td = [MTLTextureDescriptor texture2DDescriptorWithPixelFormat:MTLPixelFormatRGBA32Float width:16 height:16 mipmapped:NO];
    td.textureType = MTLTextureType2DMultisample;
    td.sampleCount = 4;
    td.usage = MTLTextureUsageRenderTarget | MTLTextureUsageShaderRead;
    td.storageMode = MTLStorageModePrivate;
    id<MTLTexture> target = [dev newTextureWithDescriptor:td];
    MTLRenderPassDescriptor *rp = [MTLRenderPassDescriptor renderPassDescriptor];
    rp.colorAttachments[0].texture = target;
    rp.colorAttachments[0].loadAction = MTLLoadActionClear;
    rp.colorAttachments[0].storeAction = MTLStoreActionStore;
    id<MTLBuffer> out = [dev newBufferWithLength:64 options:0];
    id<MTLCommandBuffer> cb = [[dev newCommandQueue] commandBuffer];
    id<MTLRenderCommandEncoder> r = [cb renderCommandEncoderWithDescriptor:rp];
    [r setRenderPipelineState:render];
    [r drawPrimitives:MTLPrimitiveTypeTriangle vertexStart:0 vertexCount:3];
    [r endEncoding];
    id<MTLComputeCommandEncoder> c = [cb computeCommandEncoder];
    [c setComputePipelineState:read];
    [c setTexture:target atIndex:0];
    [c setBuffer:out offset:0 atIndex:0];
    [c dispatchThreadgroups:MTLSizeMake(1, 1, 1) threadsPerThreadgroup:MTLSizeMake(1, 1, 1)];
    [c endEncoding];
    finish(cb);
    printf("  samples of one pixel as fract(x) fract(y) z sample:");
    show(out.contents, 16, scalar(@"float"));
}
static void setVersion(MTLCompileOptions *o, NSString *std) {
    NSArray *v = [std componentsSeparatedByString:@"."];
    if (v.count == 2) o.languageVersion = (MTLLanguageVersion)(([v[0] integerValue] << 16) | [v[1] integerValue]);
}

static NSDictionary *directives(NSString *src) {
    NSMutableDictionary *d = [NSMutableDictionary dictionary];
    for (NSString *line in [src componentsSeparatedByString:@"\n"]) {
        NSRange r = [line rangeOfString:@"//!"];
        if (r.location == NSNotFound) continue;
        for (NSString *part in [[line substringFromIndex:r.location + 3] componentsSeparatedByString:@";"]) {
            NSMutableArray *w = [[part componentsSeparatedByString:@" "] mutableCopy];
            [w removeObject:@""];
            if (!w.count) continue;
            if (!d[w[0]]) d[w[0]] = [NSMutableArray array];
            [d[w[0]] addObject:w];
        }
    }
    return d;
}

static void runKernel(id<MTLComputePipelineState> pso, id<MTLFunction> fn, NSDictionary *d) {
    NSArray *g = d[@"grid"][0];
    NSUInteger grid = [g[1] integerValue], group = g.count > 2 ? [g[2] integerValue] : grid;
    id<MTLCommandBuffer> cb = [[dev newCommandQueue] commandBuffer];
    id<MTLComputeCommandEncoder> c = [cb computeCommandEncoder];
    [c setComputePipelineState:pso];
    NSMutableDictionary<NSNumber *, id> *buffers = [NSMutableDictionary dictionary], *textures = [NSMutableDictionary dictionary];
    NSMutableDictionary<NSNumber *, NSArray *> *specs = [NSMutableDictionary dictionary];
    for (NSArray *w in d[@"buffer"]) {
        const Scalar &s = scalar(w[2]);
        NSUInteger idx = [w[1] integerValue], count = [w[3] integerValue];
        id<MTLBuffer> b = [dev newBufferWithLength:count * s.size options:0];
        memset(b.contents, 0, b.length);
        for (NSUInteger i = 0; i < count && w.count > 4; i++)
            store((char *)b.contents + i * s.size, s, [w[4 + i % (w.count - 4)] UTF8String]);
        [c setBuffer:b offset:0 atIndex:idx];
        buffers[@(idx)] = b;
        specs[@(idx)] = w;
    }
    for (NSArray *w in d[@"texture"]) textures[@([w[1] integerValue])] = makeTexture(w);
    for (NSArray *w in d[@"alias"]) {
        id<MTLTexture> t = textures[@([w[2] integerValue])];
        if (w.count > 4) t = [t newTextureViewWithPixelFormat:t.pixelFormat textureType:t.textureType
            levels:NSMakeRange([w[3] integerValue], [w[4] integerValue]) slices:NSMakeRange(0, 1)];
        textures[@([w[1] integerValue])] = t;
    }
    for (NSNumber *i in textures) [c setTexture:textures[i] atIndex:i.unsignedIntegerValue];
    for (NSArray *w in d[@"encoder"]) [c setBuffer:[dev newBufferWithLength:4096 options:0] offset:0 atIndex:[w[1] integerValue]];
    @try {
        [c dispatchThreadgroups:MTLSizeMake(grid / group, 1, 1) threadsPerThreadgroup:MTLSizeMake(group, 1, 1)];
        [c endEncoding];
        finish(cb);
    } @catch (NSException *ex) {
        printf("  dispatch exception: %s\n", ex.reason.UTF8String);
        exit(0);
    }
    printf("  ran %lu threads, group %lu, status=%ld\n", (unsigned long)grid, (unsigned long)group, (long)cb.status);
    for (NSNumber *i in [buffers.allKeys sortedArrayUsingSelector:@selector(compare:)]) {
        const Scalar &s = scalar(specs[i][2]);
        id<MTLBuffer> b = buffers[i];
        printf("  buffer %d %s:", i.intValue, s.name);
        show(b.contents, b.length / s.size, s);
    }
    for (NSArray *w in d[@"dump"]) dumpTexture(textures[@([w[1] integerValue])]);
    // Last, because an id the encoder does not accept can abort the process.
    for (NSArray *w in d[@"encoder"]) encodeItems(fn, [w[1] integerValue], [w subarrayWithRange:NSMakeRange(2, w.count - 2)]);
}

static void runCase(NSString *path, NSString *mode) {
    NSString *src = [NSString stringWithContentsOfFile:path encoding:NSUTF8StringEncoding error:nil];
    NSDictionary *d = directives(src);
    MTLCompileOptions *o = [MTLCompileOptions new];
    o.mathMode = [mode isEqual:@"fast"] ? MTLMathModeFast : [mode isEqual:@"relaxed"] ? MTLMathModeRelaxed : MTLMathModeSafe;
    if (d[@"std"]) setVersion(o, d[@"std"][0][1]);
    NSError *e = nil;
    id<MTLLibrary> lib = [dev newLibraryWithSource:[@(kPrelude) stringByAppendingString:src] options:o error:&e];
    printf("%s\n", lib ? "compiled" : "NOT compiled");
    if (e) printf("diagnostics:\n%s\n", e.localizedDescription.UTF8String);
    if (!lib) return;
    NSArray *names = [lib.functionNames sortedArrayUsingSelector:@selector(compare:)];
    printf("functions: %s\n", [names componentsJoinedByString:@" "].UTF8String);
    for (NSArray *w in d[@"names"])
        for (NSString *n in [w subarrayWithRange:NSMakeRange(1, w.count - 1)])
            printf("newFunctionWithName(%s): %s\n", n.UTF8String, [lib newFunctionWithName:n] ? "found" : "nil");
    if (d[@"draw"]) { drawMsaa(lib); return; }
    NSString *entry = d[@"entry"] ? d[@"entry"][0][1] : nil;
    for (NSString *n in names) {
        id<MTLFunction> fn = [lib newFunctionWithName:n];
        if (fn.functionType != MTLFunctionTypeKernel) continue;
        MTLComputePipelineDescriptor *pd = [MTLComputePipelineDescriptor new];
        pd.computeFunction = fn;
        MTLComputePipelineReflection *refl = nil;
        id<MTLComputePipelineState> pso = [dev newComputePipelineStateWithDescriptor:pd
            options:MTLPipelineOptionBindingInfo | MTLPipelineOptionBufferTypeInfo reflection:&refl error:&e];
        if (!pso) { printf("kernel %s pipeline failed: %s\n", n.UTF8String, e.localizedDescription.UTF8String); continue; }
        printf("kernel %s:\n", n.UTF8String);
#ifdef __MAC_26_0
        if (@available(macOS 26.0, *)) {
            MTLSize r = pso.requiredThreadsPerThreadgroup;
            if (r.width) printf("  requiredThreadsPerThreadgroup=%lu,%lu,%lu\n", (unsigned long)r.width, (unsigned long)r.height, (unsigned long)r.depth);
        }
#endif
        reflect(refl.bindings);
        if (d[@"grid"] && (entry ? [n isEqual:entry] : names.count == 1)) runKernel(pso, fn, d);
    }
}

static void header(void) {
    printf("macOS %s\nGPU %s\nargumentBuffersSupport %ld\n", NSProcessInfo.processInfo.operatingSystemVersionString.UTF8String,
           dev.name.UTF8String, (long)dev.argumentBuffersSupport);
    NSString *src = [@(kPrelude) stringByAppendingString:@"kernel void k(device uint*o [[buffer(0)]]){o[0]=__METAL_VERSION__;}"];
    for (NSString *std in @[@"default", @"3.0", @"3.1", @"3.2", @"4.0", @"4.1"]) {
        MTLCompileOptions *o = [MTLCompileOptions new];
        setVersion(o, std);
        NSError *e = nil;
        id<MTLLibrary> lib = [dev newLibraryWithSource:src options:o error:&e];
        if (!lib) { printf("std %s refused: %s\n", std.UTF8String, e.localizedDescription.UTF8String); continue; }
        id<MTLComputePipelineState> ps = [dev newComputePipelineStateWithFunction:[lib newFunctionWithName:@"k"] error:&e];
        id<MTLBuffer> b = [dev newBufferWithLength:4 options:0];
        id<MTLCommandBuffer> cb = [[dev newCommandQueue] commandBuffer];
        id<MTLComputeCommandEncoder> c = [cb computeCommandEncoder];
        [c setComputePipelineState:ps];
        [c setBuffer:b offset:0 atIndex:0];
        [c dispatchThreadgroups:MTLSizeMake(1, 1, 1) threadsPerThreadgroup:MTLSizeMake(1, 1, 1)];
        [c endEncoding];
        finish(cb);
        printf("std %s: __METAL_VERSION__ %u\n", std.UTF8String, *(uint32_t *)b.contents);
    }
}

// Runs this binary again for one case and mode; a crash or hang costs only that case.
static void child(const char *exe, NSString *path, NSString *mode) {
    const char *argv[] = {exe, "--one", path.UTF8String, mode.UTF8String, NULL};
    pid_t pid;
    if (posix_spawn(&pid, exe, NULL, NULL, (char *const *)argv, environ)) { printf("RESULT: cannot spawn\n"); return; }
    int status = 0;
    for (int ticks = 0; waitpid(pid, &status, WNOHANG) == 0; ticks++) {
        if (ticks == 3000) { kill(pid, SIGKILL); waitpid(pid, &status, 0); printf("RESULT: timeout after 60 s\n"); return; }
        usleep(20000);
    }
    if (WIFSIGNALED(status)) printf("RESULT: killed by signal %d\n", WTERMSIG(status));
    else if (WEXITSTATUS(status)) printf("RESULT: exit %d\n", WEXITSTATUS(status));
}

int main(int argc, char **argv) {
    @autoreleasepool {
        setvbuf(stdout, NULL, _IONBF, 0);
        dev = MTLCreateSystemDefaultDevice();
        if (!dev) { printf("no Metal device\n"); return 1; }
        if (argc == 4 && !strcmp(argv[1], "--one")) { runCase(@(argv[2]), @(argv[3])); return 0; }
        if (argc != 2) { printf("usage: macprobe <cases dir>\n"); return 2; }
        NSString *root = @(argv[1]);
        NSArray *files = [[[NSFileManager defaultManager] subpathsOfDirectoryAtPath:root error:nil]
            sortedArrayUsingSelector:@selector(localizedStandardCompare:)];
        header();
        NSUInteger cases = 0;
        for (NSString *f in files) {
            if (![f hasSuffix:@".metal"]) continue;
            NSString *path = [root stringByAppendingPathComponent:f];
            NSDictionary *d = directives([NSString stringWithContentsOfFile:path encoding:NSUTF8StringEncoding error:nil]);
            NSArray *modes = d[@"modes"] ? [d[@"modes"][0] subarrayWithRange:NSMakeRange(1, [d[@"modes"][0] count] - 1)] : @[@"safe"];
            for (NSString *mode in modes) {
                printf("\n=== %s mode=%s\n", f.UTF8String, mode.UTF8String);
                child(argv[0], path, mode);
                cases++;
            }
        }
        printf("\nreport complete: %lu runs\n", (unsigned long)cases);
        return cases ? 0 : 1;
    }
}
