// EXPECT: valid
// DISASM: OpFunctionCall
// Refs #416: a specialization's member may call a function template declared between the primary and itself,
// and a member function template of the specialization may call a function declared there.
#include <metal_stdlib>
using namespace metal;
template <typename T> struct Box { static T f(T x) { return x; } template <typename U> static U m(U x) { return x; } };
template <typename U> U twice(U x) { return x + x; }
float helper(float x) { return x * 3.0f; }
template <> struct Box<int> {
	static int f(int x) { return twice(x); }
	template <typename U> static U m(U x) { return U(helper(float(x))); }
};
kernel void k(device float* out [[buffer(0)]], uint i [[thread_position_in_grid]])
{
	out[i] = float(Box<int>::f(2)) + Box<int>::m(2.0f) + Box<float>::f(1.0f);
}
