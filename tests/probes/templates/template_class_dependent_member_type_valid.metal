// EXPECT: valid
// DISASM: OpFunctionCall
// Refs #416: a member type of a class template instance over a function template's parameter ("typename
// Traits<T>::Component", an alias template over T) is a non-deduced context: T comes from the other
// parameters, and the member type is read when the instance is made. A local typedef names it in the body.
#include <metal_stdlib>
using namespace metal;
template <typename T, unsigned N> struct Helper;
template <> struct Helper<float, 3> { using Type = float3; };
template <> struct Helper<float, 4> { using Type = float4; };
template <typename T, unsigned N> using Vec = typename Helper<T, N>::Type;
template <typename V> struct Traits;
template <> struct Traits<float3> { typedef float Component; enum { kLength = 3 }; };
template <> struct Traits<float4> { typedef float Component; enum { kLength = 4 }; };
template <typename T, unsigned N> struct Widen;
template <typename T> struct Widen<T, 4> { static Vec<T, 4> run(Vec<T, 4> s) { return s; } };
template <typename T> struct Widen<T, 3> { static Vec<T, 4> run(Vec<T, 3> s) { return Vec<T, 4>(s, T(1)); } };
template <typename V> Vec<typename Traits<V>::Component, 4> widen(V v)
{
	typedef typename Traits<V>::Component C;
	const unsigned L = Traits<V>::kLength;
	return Widen<C, L>::run(v);
}
template <typename V> typename Traits<V>::Component first(V v, Vec<float, 4> w) { return v.x + w.w; }
kernel void k(device float4* out [[buffer(0)]], uint i [[thread_position_in_grid]])
{
	out[i] = widen(float3(1.0f, 2.0f, 3.0f)) + widen(float4(4.0f)) + float4(first(float3(1.0f), float4(2.0f)));
}
