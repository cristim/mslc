// EXPECT: valid
// DISASM: OpFunctionCall
// Refs #416: instances a function template names are made together, so that each instance's member templates
// can name the others: Pow<N> calls Pow<N-1> beside a class template and a struct declared after Pow.
#include <metal_stdlib>
using namespace metal;
template <int N> struct Pow {
	template <typename T> static T eval(T x) { return x * Pow<N - 1>::eval(x); }
};
template <> struct Pow<0> {
	template <typename T> static T eval(T) { return T(1); }
};
template <typename T, int N> struct VecOp {
	static T run(T x) { return VecOp<T, N - 1>::run(x + T(N)); }
};
template <typename T> struct VecOp<T, 0> {
	static T run(T x) { return x; }
};
struct Late { float v; };
template <typename S> struct Holder {
	template <int N> static float get(S s) { return Pow<N>::eval(s.v) + VecOp<float, N>::run(s.v); }
};
kernel void k(device float* out [[buffer(0)]], uint i [[thread_position_in_grid]])
{
	Late l{ float(i) + 1.0f };
	out[i] = Holder<Late>::get<3>(l) + Pow<2>::eval(2.0f);
}
