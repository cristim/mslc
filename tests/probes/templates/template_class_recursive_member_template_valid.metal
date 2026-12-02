// EXPECT: valid
// DISASM: OpFunctionCall
// Refs #416: Pow<N> calls Pow<N-1> through a member function template of an instance made inside a function
// template's body, and stops at an explicit Pow<0> declared between the primary and its first use.
#include <metal_stdlib>
using namespace metal;
template <int N> struct Pow {
	template <typename T> static T eval(T x) { return x * Pow<N - 1>::eval(x); }
};
template <> struct Pow<0> {
	template <typename T> static T eval(T) { return T(1); }
};
template <typename T> struct Box {
	T x;
	template <int N> T transform() const { return Pow<N>::eval(x) + T(N); }
};
kernel void k(device float* out [[buffer(0)]], uint i [[thread_position_in_grid]])
{
	Box<float> b{ float(i) + 1.0f };
	out[i] = b.transform<3>() + Pow<4>::eval(2.0f);
}
