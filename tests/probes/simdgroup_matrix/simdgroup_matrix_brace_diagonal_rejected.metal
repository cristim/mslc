// EXPECT: error brace initialization of metal::simdgroup_float8x8 with declared constructors is not lowered yet
// Apple accepts m{v} as the diagonal constructor; a braced call of a constructor is not lowered yet.
#include <metal_stdlib>
using namespace metal;
kernel void k(device float* a [[buffer(0)]], device float* o [[buffer(1)]]) {
	simdgroup_float8x8 m{1.0f};
}
