// EXPECT: valid
//
// A kernel's threadgroup argument reaches simdgroup_load, whole (#517).
#include <metal_stdlib>
using namespace metal;
kernel void k(threadgroup float* t [[threadgroup(0)]]) {
	simdgroup_float8x8 m;
	simdgroup_load(m, t);
}
