// EXPECT: valid
// MoltenVK's command shaders hold such a helper, which none of its kernels calls.
#include <metal_stdlib>
using namespace metal;
static void rows(const device void* from, thread void* to, uint height, ulong pitch) {
	const device uint* source = (const device uint*)from;
	for (uint y = 0; y < height; ++y) {
		thread uint* row = (thread uint*)((thread uchar*)to + y * pitch);
		row[0] = source[y];
	}
}
kernel void k(device uint* o [[buffer(0)]]) { o[0] = 1; }
