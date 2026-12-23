// Diffcheck kernel for partial ordering and deduction of non-type arguments in class template instances (#583).
#include <metal_stdlib>
using namespace metal;
// RUN: grid=16 local=16 seed=13 cases=2 elems=64

template <typename T, int N> struct Box { T v; };

template <typename R, int N, typename T>
static uint f(Box<T, N>, R) { return 1u; }

template <typename R, int N, typename T, typename U>
static uint f(Box<T, 3>, U) { return 2u; }

template <typename T, int N>
static uint getN(Box<T, N>) { return uint(N); }

template <typename T, typename U, int N>
static uint sameN(Box<T, N>, Box<U, N>) { return uint(N) + 10u; }

kernel void template_nontype_class_ordering(device const uint *seed [[buffer(0)]],
                                            device uint *out [[buffer(1)]],
                                            uint i [[thread_position_in_grid]]) {
	uint x = seed[i] & 1023u;
	Box<uint, 3> b3 = { x + 1u };
	Box<uint, 4> b4 = { x + 2u };
	Box<float, 4> bf4 = { float(x + 3u) };
	out[i * 4u + 0u] = f<uint, 3>(b3, x + 1u);
	out[i * 4u + 1u] = f<uint, 4>(b4, x + 1u);
	out[i * 4u + 2u] = getN(b4);
	out[i * 4u + 3u] = sameN(b4, bf4);
}
