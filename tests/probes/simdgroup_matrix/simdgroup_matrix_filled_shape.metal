// EXPECT: valid
// DISASM-NOT: OpSRem
// make_filled_simdgroup_matrix writes its value to every element: no remainder of the index is taken.
#include <metal_stdlib>
using namespace metal;
kernel void k(device float* a [[buffer(0)]], device float* o [[buffer(1)]]) {
	simdgroup_store(make_filled_simdgroup_matrix<float, 8, 8>(a[0]), o);
}
