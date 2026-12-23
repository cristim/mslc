// EXPECT: error it is overloaded
// mslc limit: an overloaded helper is left as written, so a struct of resources cannot be passed to it.
#include <metal_stdlib>
using namespace metal;
struct S { device float* p; };
float g(S s, float x) { return s.p[0] * x; }
float g(device float* p, int x) { return 7.0f; }
kernel void k(S s, device float* o [[buffer(5)]]) { o[0] = g(s, 1); }
