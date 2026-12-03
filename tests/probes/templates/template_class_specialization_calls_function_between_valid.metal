// EXPECT: valid
// DISASM: OpFunctionCall
// Refs #416: an explicit specialization, a partial one, a non-static member and an overload set may call a
// function declared between the primary template and the specialization, as in Apple.
#include <metal_stdlib>
using namespace metal;
template <typename T, int N> struct Box { static float f() { return 1.0f; } float g() const { return 2.0f; } };
float helper() { return 5.0f; }
float over(float x) { return x; }
float over(int x) { return float(x) * 2.0f; }
template <> struct Box<int, 1> { static float f() { return helper(); } float g() const { return over(3); } };
template <typename T> struct Box<T, 2> { static float f() { return helper() + over(1.0f); } float g() const { return over(2); } };
kernel void k(device float* out [[buffer(0)]], uint i [[thread_position_in_grid]])
{
	Box<int, 1> a; Box<float, 2> b;
	out[i] = Box<int, 1>::f() + Box<float, 2>::f() + a.g() + b.g() + Box<float, 3>::f();
}
