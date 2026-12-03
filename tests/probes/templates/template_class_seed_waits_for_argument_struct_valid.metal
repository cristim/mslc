// EXPECT: valid
// DISASM: OpFunctionCall
// Refs #416: a seed whose argument struct is declared later waits without holding back the seeds after it:
// Pow<N>::eval names Pow<N-1> and then Wrap<T> for a struct Late declared after Pow, and the Pow instances
// are still made together.
#include <metal_stdlib>
using namespace metal;
template <typename T> struct Wrap { static float v() { return 1.0f; } };
template <int N> struct Pow {
	template <typename T> static float eval(T x) { return Pow<N - 1>::eval(x) + Wrap<T>::v(); }
};
template <> struct Pow<0> {
	template <typename T> static float eval(T) { return 0.0f; }
};
struct Late { float v; };
kernel void k(device float* out [[buffer(0)]], uint i [[thread_position_in_grid]])
{
	Late l{ float(i) };
	out[i] = Pow<3>::eval(l);
}
