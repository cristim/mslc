// RUN: grid=64 local=8 seed=1 cases=3
#include <metal_stdlib>
using namespace metal;
// MSL 2.12.1.3, C++17: references to arrays, "T (&a)[N]", from buffers and local arrays, with sizeof, passed on, with N deduced,
// and of two dimensions in thread memory.
static uint last(constant uint (&a)[4]) { return a[sizeof(a) / sizeof(a[0]) - 1]; }
static void bump(thread uint (&m)[2][3], uint v) { m[1][2] += v + uint(sizeof(m)); }
template <uint N> static uint total(const thread uint (&x)[N]) {
	uint s = N;
	for (uint i = 0; i < N; ++i) { s = s * 3 + x[i]; }
	return s;
}
kernel void array_reference_parameters(device uint *o [[buffer(0)]], constant uint (&a [[buffer(1)]])[4],
	uint g [[thread_position_in_grid]])
{
	uint m[2][3] = { { a[0], a[1], a[2] }, { a[3], g, 7 } };
	bump(m, a[g % 4]);
	uint two[2] = { g, a[1] };
	uint five[5] = { a[0], a[1], a[2], a[3], g };
	o[g] = m[1][2] + last(a) * 5 + total(two) * 7 + total(five) * 11 + uint(sizeof(a));
}
