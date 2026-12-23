// EXPECT: error which mslc does not lower for it
// A conditional of two structs is no struct the members of which can be passed; the unnamed one is not used for it.
#include <metal_stdlib>
using namespace metal;
struct S { device float* p; };
static float get(S s) { return s.p[0]; }
static float run(S, S b, bool c) { return get(c ? b : b); }
kernel void k(S x, S y, device float* o [[buffer(5)]]) { o[0] = run(x, y, true); }
