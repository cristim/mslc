// EXPECT: valid
// DISASM-NOT: Fma
// simdgroup_matrix without template arguments, and a member spelled like a library name, are the file's own names
// when it does not use the metal namespace: the library does not claim them.
#include <metal_stdlib>
struct Holder { float make_filled_simdgroup_matrix; };
kernel void k(device float* a [[buffer(0)]]) {
	float simdgroup_matrix = a[1];
	Holder h;
	h.make_filled_simdgroup_matrix = simdgroup_matrix;
	a[0] = h.make_filled_simdgroup_matrix;
}
