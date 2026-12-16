// EXPECT: valid
// elements_per_row, matrix_origin and transpose_matrix, constant and computed, on an offset pointer and on &a[i];
// an int for matrix_origin converts to ulong2, as Apple takes it.
#include <metal_stdlib>
using namespace metal;
kernel void k(device float* a [[buffer(0)]], device float* o [[buffer(1)]]) {
	uint e = uint(a[0]);
	simdgroup_float8x8 m;
	simdgroup_load(m, a + 64, 16, ulong2(2, 1));
	simdgroup_store(m, o + 64, 16, ulong2(3, 1), true);
	simdgroup_load(m, &a[8], e, ulong2(e, e), e > 3);
	simdgroup_store(m, &o[3], 12, 0);
}
