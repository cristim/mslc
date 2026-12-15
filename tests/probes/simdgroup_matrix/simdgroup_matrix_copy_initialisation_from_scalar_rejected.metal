// EXPECT: error a struct converts to another form of itself only
// The diagonal constructor is explicit. Apple refuses the copy-initialisation too.
#include <metal_stdlib>
using namespace metal;
kernel void k(device float* a [[buffer(0)]], device float* o [[buffer(1)]]) {
	simdgroup_float8x8 m = 1.0f;
}
