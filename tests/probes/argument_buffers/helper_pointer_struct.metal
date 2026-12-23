// EXPECT: valid
// A nested struct with a pointer and no texture goes to a "constant P&" helper.
#include <metal_stdlib>
using namespace metal;
struct P { device float *p; float k; };
struct S { texture2d<float> t; P in; };
static float h(constant P &p) { return p.p[0] * p.k; }
kernel void k(constant S &s [[buffer(0)]], device float *o [[buffer(1)]]) { o[0] = h(s.in); }
