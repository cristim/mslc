// EXPECT: valid
// DISASM: OpTypeInt 32 1
// The structs Metal declares for the arguments of indirect draws and dispatches; a kernel fills them.
#include <metal_stdlib>
using namespace metal;
kernel void k(device MTLDrawPrimitivesIndirectArguments* draw [[buffer(0)]],
	device MTLDrawIndexedPrimitivesIndirectArguments* indexed [[buffer(1)]],
	device MTLDrawPatchIndirectArguments* patch [[buffer(2)]],
	device MTLDispatchThreadgroupsIndirectArguments* dispatch [[buffer(3)]], constant uint& n [[buffer(4)]]) {
	draw[0].vertexCount = n * 3;
	draw[0].instanceCount = 1;
	draw[0].vertexStart = draw[0].baseInstance = 0;
	indexed[1].indexCount = n * 3;
	indexed[1].instanceCount = indexed[1].indexStart = indexed[1].baseInstance = 1;
	indexed[1].baseVertex = -1;
	patch[2].patchCount = patch[2].instanceCount = patch[2].patchStart = patch[2].baseInstance = n;
	dispatch[0].threadgroupsPerGrid[2] = sizeof(MTLDrawIndexedPrimitivesIndirectArguments);
}
