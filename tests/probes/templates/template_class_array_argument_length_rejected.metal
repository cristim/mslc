// EXPECT: error no matching function for call to "f"
// Refs cristim/mslc#548: B<array<uint, 2>> and B<array<uint, 3>> are two types, so one T cannot be deduced from both.
#include <metal_stdlib>
using namespace metal;
template <typename T> struct B { T v; };
template <typename T> uint f(B<T> a, B<T> b) { return 0u; }
kernel void k(device uint *o [[buffer(0)]])
{ B<array<uint, 2>> a = {}; B<array<uint, 3>> b = {}; o[0] = f(a, b); }
