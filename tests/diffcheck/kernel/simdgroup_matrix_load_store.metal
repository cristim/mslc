// simdgroup_load and simdgroup_store against the Apple GPU: the default 8-wide layout, a stride with an origin, the
// transposed forms, a const source, an array element and a struct field as the matrix, and the diagonal, filled
// and zero values. Every thread passes the same arguments, which is the use Apple defines, and a threadgroup is
// one whole simdgroup of 32: with fewer threads Apple's own result is partial.
#include <metal_stdlib>
using namespace metal;
// RUN: grid=64 local=32 seed=1 cases=3 elems=2048
struct Pair { simdgroup_float8x8 m; int tag; simdgroup_float8x8 more[2]; };
kernel void k(device float* a [[buffer(0)]], const device float* c [[buffer(1)]], device half* h [[buffer(2)]],
	device float* o [[buffer(3)]], device half* oh [[buffer(4)]]) {
	simdgroup_float8x8 m;
	simdgroup_load(m, a);
	simdgroup_store(m, o);
	simdgroup_load(m, a + 64, 16, ulong2(2, 1));
	simdgroup_store(m, o + 64);
	simdgroup_load(m, c, 8, ulong2(0, 0), true);
	simdgroup_store(m, o + 128, 16, ulong2(3, 1));
	simdgroup_load(m, &c[32], 24, ulong2(5, 3), true);
	simdgroup_store(m, o + 384, 12, ulong2(1, 2), true);
	simdgroup_matrix<float, 8, 8> n[2];
	simdgroup_load(n[1], a + 512);
	simdgroup_load(n[0], a + 640, 9);
	simdgroup_store(n[1], o + 512);
	simdgroup_store(n[0], o + 576);
	Pair p;
	simdgroup_load(p.m, c + 256, 10, ulong2(1, 0));
	simdgroup_store(p.m, o + 640);
	Pair pairs[2];
	simdgroup_load(pairs[1].more[0], a + 300, 8, ulong2(0, 0), true);
	simdgroup_load(p.more[1], c + 400);
	simdgroup_store(pairs[1].more[0], o + 1024);
	simdgroup_store(p.more[1], o + 1088);
	simdgroup_store(simdgroup_float8x8(a[3]), o + 704);
	simdgroup_store(make_filled_simdgroup_matrix<float, 8>(a[5]), o + 768);
	simdgroup_store(simdgroup_float8x8(), o + 832);
	const simdgroup_float8x8 d(2);
	simdgroup_float8x8 e = d, z{};
	simdgroup_store(e, o + 896);
	simdgroup_store(z, o + 960, 8, 0);
	simdgroup_half8x8 q;
	simdgroup_load(q, h + 7, 11, ulong2(2, 3), true);
	simdgroup_store(q, oh);
	simdgroup_store(simdgroup_matrix<half, 8>(h[1]), oh + 64, 16, ulong2(8, 8));
	simdgroup_store(make_filled_simdgroup_matrix<half, 8, 8>(a[2]), oh + 512);
}
