// An offset into a buffer chooses the overload the buffer's own pointer does: a + n, &a[i] and an offset
// from a pointer cast, in the kernel and in a helper. Each overload adds its own constant.
#include <metal_stdlib>
using namespace metal;
// RUN: grid=64 local=8 seed=1 cases=3
inline float g(device float* p) { return p[0] + 1000.0f; }
inline float g(const device float* p) { return p[0] + 2000.0f; }
inline float g(device uint* p) { return float(p[0] & 255u) + 3000.0f; }
inline float g(const device int* p) { return float(p[0] & 255) + 4000.0f; }
inline float w(device float* p, const device int* q) { return g(p + 1) + g(&q[2]); }
kernel void k(device float* a [[buffer(0)]], const device float* c [[buffer(1)]], const device int* n [[buffer(2)]],
	device float* o [[buffer(3)]], uint i [[thread_position_in_grid]]) {
	o[i * 4 + 0] = g(a + i);
	o[i * 4 + 1] = g(&c[i]) + g(c + 1);
	o[i * 4 + 2] = g(n + i) + g((device uint*)a + i);
	o[i * 4 + 3] = w(a, n);
}
