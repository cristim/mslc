// simdgroup_multiply, simdgroup_multiply_accumulate, operator* and operator*= against the Apple GPU, bit for bit:
// each element is c[r][c] with a[r][k] * b[k][c] added by a fused multiply-add for k = 0 to 7 in that order, so
// random inputs only match when the order and the fusing do. One threadgroup is one whole simdgroup of 32.
#include <metal_stdlib>
using namespace metal;
// RUN: grid=64 local=32 seed=1 cases=4 elems=1024
kernel void k(device float* a [[buffer(0)]], const device float* b [[buffer(1)]], device float* o [[buffer(2)]]) {
	simdgroup_float8x8 x, y, c, d;
	simdgroup_load(x, a);
	simdgroup_load(y, b, 16, ulong2(3, 2));
	simdgroup_load(c, a + 64);
	simdgroup_multiply(d, x, y);
	simdgroup_store(d, o);
	simdgroup_multiply_accumulate(d, x, y, c);
	simdgroup_store(d, o + 64);
	simdgroup_multiply_accumulate(c, y, x, c);
	simdgroup_store(c, o + 128);
	simdgroup_store(x * y, o + 192);
	simdgroup_store(y * x * simdgroup_float8x8(a[200]), o + 256);
	simdgroup_float8x8 m[2];
	simdgroup_load(m[0], b + 300, 8, ulong2(0, 0), true);
	m[1] = x;
	m[1] *= m[0];
	simdgroup_multiply(m[0], m[1], m[1]);
	simdgroup_store(m[1], o + 320);
	simdgroup_store(m[0], o + 384);
	simdgroup_multiply(x, x, make_filled_simdgroup_matrix<float, 8, 8>(a[201]));
	simdgroup_store(x, o + 448);
}
