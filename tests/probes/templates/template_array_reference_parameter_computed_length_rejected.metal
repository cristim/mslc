// EXPECT: error whose length names the template parameter "N" other than alone
// MSL 2.12.1.3, C++17: C++ takes N from a and checks b.
#include <metal_stdlib>
using namespace metal;
template <int N> static uint f(thread uint (&a)[N], thread uint (&b)[N + 1]) { return N; }
kernel void k(device uint *o [[buffer(0)]]) { uint x[3] = { 1, 2, 3 }; uint y[4] = { 1, 2, 3, 4 }; o[0] = f(x, y); }
