// EXPECT: error no matching function for call to "f"
// Refs cristim/mslc#548: an array argument is not the element type a signature spells beside a deduced one.
#include <metal_stdlib>
using namespace metal;
template <typename A, typename C> struct P { A a; C c; };
template <typename T> uint f(P<T, uint> p) { return 1u; }
kernel void k(device uint *o [[buffer(0)]])
{ P<uint, array<uint, 2>> p = {}; o[0] = f(p); }
