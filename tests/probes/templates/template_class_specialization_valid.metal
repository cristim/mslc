// EXPECT: valid
// DISASM: OpFunctionCall
// Refs #416: an explicit and a partial specialization are chosen over the primary, a forward declaration
// is completed by a later definition, and Pow<N> stops at its explicit Pow<0>.
#include <metal_stdlib>
using namespace metal;
template <typename T, int N> struct W;
template <typename T, int N> struct W { static T f(T v) { return v + T(100); } };
template <typename T> struct W<T, 4> { static T f(T v) { return v * T(2); } };
template <> struct W<float, 8> { static float f(float v) { return v - 1.0f; } };
template <int N> struct Pow { static float eval(float x) { return x * Pow<N - 1>::eval(x); } };
template <> struct Pow<0> { static float eval(float) { return 1.0f; } };
template <typename T> struct Box { T v; int tag() const { return 1; } };
template <> struct Box<int> { int v; int tag() const { return 2; } };
kernel void k(device float* out [[buffer(0)]], uint i [[thread_position_in_grid]])
{
	Box<float> a; Box<int> b;
	out[i] = W<float, 3>::f(1.0f) + W<float, 4>::f(2.0f) + W<float, 8>::f(3.0f) + Pow<3>::eval(2.0f)
		+ float(a.tag() * 10 + b.tag());
}
