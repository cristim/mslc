// EXPECT: valid
// "*s" and "s[0]" of a pointer to an argument buffer name the buffer for helpers and locals.
#include <metal_stdlib>
using namespace metal;
struct M { texture2d<float> t; float k; };
struct S { M a; M b; };
static float g(constant M &m) { return m.t.read(uint2(0)).x * m.k; }
static float h(constant S &s) { return g(s.b); }
kernel void k(constant S *s [[buffer(0)]], device float *o [[buffer(1)]]) {
    constant S &r = *s;
    o[0] = h(*s) + h(s[0]) + g((*s).b) + g(s[0].b) + h(r) + g(r.b);
}
