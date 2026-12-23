// Diffcheck kernel for partial ordering and deduction of non-type arguments in class template instances (#583).
#include <metal_stdlib>
using namespace metal;

template <typename T, int N> struct Box { T v; };

template <typename R, int N, typename T>
static uint f(Box<T, N>, R) { return 1u; }

template <typename R, int N, typename T, typename U>
static uint f(Box<T, 3>, U) { return 2u; }

template <typename T, int N>
static uint getN(Box<T, N>) { return uint(N); }

template <typename T, typename U, int N>
static uint sameN(Box<T, N>, Box<U, N>) { return uint(N) + 10u; }

kernel void template_nontype_class_ordering(device uint *out [[buffer(0)]],
                                            uint tid [[thread_position_in_grid]]) {
	if (tid != 0u) return;
	Box<uint, 3> b3 = { 1u };
	Box<uint, 4> b4 = { 2u };
	Box<float, 4> bf4 = { 3.0f };
	out[0] = f<uint, 3>(b3, 1u);
	out[1] = f<uint, 4>(b4, 1u);
	out[2] = getN(b4);
	out[3] = sameN(b4, bf4);
}
