// EXPECT: valid
// DISASM: OpFunctionCall
// Refs #416: an alias template names the type its arguments make: a library vector, a member type of a class
// template instance, with a default argument, and in a signature.
#include <metal_stdlib>
using namespace metal;
template <typename T> using V2 = vec<T, 2>;
template <typename T> struct Traits { typedef T Component; using Wide = float4; };
template <typename T> using Comp = typename Traits<T>::Component;
template <typename T, int N = 2> using Wide = typename Traits<T>::Wide;
Comp<float> twice(Comp<float> x) { return x * 2.0f; }
kernel void k(device float* out [[buffer(0)]], uint i [[thread_position_in_grid]])
{
	V2<float> a = V2<float>(1.0f, 2.0f);
	Wide<int> w = float4(3.0f);
	Wide<int, 5> v = w;
	out[i] = twice(a.y) + w.x + v.w;
}
