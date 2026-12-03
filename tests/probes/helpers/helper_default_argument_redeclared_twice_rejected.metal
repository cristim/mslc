// EXPECT: error redefinition of the default argument
// Refs #465: Apple: "redefinition of default argument", also across a prototype and a definition.
#include <metal_stdlib>
using namespace metal;
float u(float a, float b = 2.0f);
float u(float a, float b = 3.0f) { return a + b; }
kernel void k(device float* r [[buffer(0)]], uint g [[thread_position_in_grid]]) { r[g] = u(1.0f); }
