// EXPECT: valid
// DISASM-MATCH: OpConstant %uint 41($|[^0-9])
// DISASM-NOT: OpConstant %uint 99
// Refs cristim/mslc#548: an array of vectors, or of uint, is one type in a signature, not a vector or its element:
// the more specialized template is chosen, so the general one is never instantiated.
#include <metal_stdlib>
using namespace metal;
template <typename T, typename U> struct P { T a; U b; };
template <typename T> uint f(P<T, array<float3, 2>> p) { return 41u; }
template <typename T> uint g(P<T, array<uint, 2>> p) { return 41u; }
template <typename T, typename U> uint f(P<T, U> p) { return 99u; }
template <typename T, typename U> uint g(P<T, U> p) { return 99u; }
kernel void k(device uint *o [[buffer(0)]])
{ P<uint, array<float3, 2>> p = {}; P<uint, array<uint, 2>> q = {}; o[0] = f(p); o[1] = g(q); }
