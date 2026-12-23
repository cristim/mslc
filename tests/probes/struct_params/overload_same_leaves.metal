// EXPECT: valid
// An overload with the parameters the struct would flatten to is no redefinition.
#include <metal_stdlib>
using namespace metal;
struct S { device float* p; device float* q; };
float g(S s) { return s.p[0] * s.q[0]; }
float g(device float* p, device float* q) { return 7.0f; }
kernel void k(device float* o [[buffer(0)]], device float* i [[buffer(1)]]) { o[0] = g(o, i); }
