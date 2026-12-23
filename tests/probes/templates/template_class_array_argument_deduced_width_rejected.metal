// EXPECT: error a template argument that is a pointer, an array
// Refs cristim/mslc#548: array<vec<float, N>, 2> with N to deduce is not matched, rather than taken for a vector.
#include <metal_stdlib>
using namespace metal;
template <typename T> struct B { T v; };
template <int N> uint f(B<array<vec<float, N>, 2>> b) { return uint(N); }
template <typename T> uint f(B<T> b) { return 99u; }
kernel void k(device uint *o [[buffer(0)]])
{ B<array<float3, 2>> b = {}; o[0] = f(b); }
