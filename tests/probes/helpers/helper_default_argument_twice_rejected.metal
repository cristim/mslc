// EXPECT: error redefinition of the default argument of parameter 2
#include <metal_stdlib>
using namespace metal;
float f(float a, float b = 1.0f);
float f(float a, float b = 2.0f) { return a + b; }
kernel void k(device float* out [[buffer(0)]], uint i [[thread_position_in_grid]])
{ out[i] = f(1.0f); }
