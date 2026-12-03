// EXPECT: error follows one with a default argument and has none
#include <metal_stdlib>
using namespace metal;
float f(float a = 1.0f, float b) { return a + b; }
kernel void k(device float* out [[buffer(0)]], uint i [[thread_position_in_grid]])
{ out[i] = f(1.0f, 2.0f); }
