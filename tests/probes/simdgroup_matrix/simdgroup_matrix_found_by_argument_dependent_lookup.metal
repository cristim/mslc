// EXPECT: valid
// Without a using directive the type needs metal::, and the functions are found through their arguments.
#include <metal_stdlib>
kernel void k(device float* a [[buffer(0)]]) {
	metal::simdgroup_float8x8 m;
	simdgroup_load(m, a);
	metal::simdgroup_store(m, a + 64);
}
