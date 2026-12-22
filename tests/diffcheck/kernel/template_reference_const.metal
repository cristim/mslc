// Which of "thread T &" and "const thread T &" a call takes (cristim/mslc#580): the write through the mutable one
// reaches the variable, and a const object goes to the const one, so a wrong choice stores another value.
#include <metal_stdlib>
using namespace metal;
// RUN: grid=16 local=16 seed=13 cases=2 elems=64

template <typename T> uint f(thread T &a) { a += 100u; return 1u; }
template <typename T> uint f(const thread T &a) { return uint(a) * 2u; }

kernel void template_reference_const(
	device const uint *seed [[buffer(0)]], device uint *out [[buffer(1)]],
	uint i [[thread_position_in_grid]])
{
	uint x = seed[i] & 1023u;
	const uint y = seed[i + 16u] & 1023u;
	out[i * 4u + 0u] = f(x);
	out[i * 4u + 1u] = x;
	out[i * 4u + 2u] = f(y);
	out[i * 4u + 3u] = f(x + 1u);
}
