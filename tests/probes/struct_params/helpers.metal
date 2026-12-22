// EXPECT: valid
// MSL specification 2.12.2: a user function takes a struct of textures and samplers as well: the whole struct, a
// nested one, a copy, or single members passed on.
// DISASM: OpImageSampleExplicitLod
// DISASM: OpImageFetch
#include <metal_stdlib>
using namespace metal;
struct Foo { texture2d<float> a [[texture(0)]]; depth2d<float> b [[texture(1)]]; };
struct Bar { Foo f; sampler s [[sampler(0)]]; };

static float load(texture2d<float> t) { return t.read(uint2(0)).x; }
static float inner(Foo f) { return load(f.a) + f.b.read(uint2(0)); }
static float outer(thread const Bar& b) { return inner(b.f) + b.f.a.sample(b.s, float2(0), level(0)).x; }

kernel void k(Bar b, device float* o [[buffer(0)]])
{
	Bar copy = b;
	o[0] = outer(b) + outer(copy) + inner(b.f) + load(b.f.a);
}
