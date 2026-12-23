// EXPECT: error candidates: template h(thread uint (&)[3])
// MSL 2.12.1.3, C++17: an explicit template argument fixes the length.
#include <metal_stdlib>
using namespace metal;
template <int N> static uint h(thread uint (&a)[N]) { return a[0]; }
kernel void k(device uint *o [[buffer(0)]]) { uint x[2] = { 1, 2 }; o[0] = h<3>(x); }
