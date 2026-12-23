// EXPECT: error a template argument that is a pointer, an array
// Refs cristim/mslc#548: array<T, N> over a type still to deduce is not matched, rather than taken for T.
#include <metal_stdlib>
using namespace metal;
template <typename T> struct B { T v; };
template <typename T> uint f(B<array<T, 2>> b) { return sizeof(T); }
kernel void k(device uint *o [[buffer(0)]])
{ B<array<uint, 2>> b = {}; o[0] = f(b); }
