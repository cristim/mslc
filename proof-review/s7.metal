// EXPECT: valid: two unnamed struct parameters, neither used
#include <metal_stdlib>
using namespace metal;
struct S { device float* p; };
static float run(S, S, float v) { return v; }
kernel void k(S x, S y, device float* o [[buffer(5)]]) { o[0] = run(x, y, 2); }
