// EXPECT: error expected ; after an expression statement
// Apple: unknown type name 'simdgroup_float8x8'; did you mean 'metal::simdgroup_float8x8'?
#include <metal_stdlib>
kernel void k(device float* a [[buffer(0)]], device float* o [[buffer(1)]]) {
	simdgroup_float8x8 m;
}
