// EXPECT: valid
// So does one with [[id]] members only.
#include <metal_stdlib>
using namespace metal;
struct D { float j [[id(1)]]; float k [[id(3)]]; };
struct T { texture2d<float> t; D a; D b; };
static float g(constant D &d) { return d.k; }
kernel void k(constant T &s [[buffer(0)]], device float *o [[buffer(1)]]) { o[0] = g(s.b); }
