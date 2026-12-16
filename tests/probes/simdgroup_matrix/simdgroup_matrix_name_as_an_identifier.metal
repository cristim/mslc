// EXPECT: valid
// DISASM-NOT: Fma
// A variable named simdgroup_matrix or make_filled_simdgroup_matrix, and a member spelled like a library name, are the
// file's own, also before a "<": the library does not claim a name the file uses without template arguments.
#include <metal_stdlib>
struct Holder { float make_filled_simdgroup_matrix; };
kernel void k(device float* a [[buffer(0)]]) {
	float simdgroup_matrix = a[1];
	float make_filled_simdgroup_matrix = a[2];
	Holder h;
	h.make_filled_simdgroup_matrix = simdgroup_matrix;
	if (simdgroup_matrix < 3.0f) { a[0] = h.make_filled_simdgroup_matrix; }
	a[3] = make_filled_simdgroup_matrix < a[4] ? 1.0f : 2.0f;
}
