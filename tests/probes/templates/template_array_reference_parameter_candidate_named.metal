// EXPECT: error thread <T> (&)[N]
// MSL 2.12.1.3, C++17: a candidate is printed as the reference it is.
#include <metal_stdlib>
using namespace metal;
template <typename T, int N> static uint f(thread T (&a)[N]) { return N; }
kernel void k(device uint *o [[buffer(0)]]) { uint x = 1; o[0] = f(x); }
