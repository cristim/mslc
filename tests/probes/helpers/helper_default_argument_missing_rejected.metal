// EXPECT: error call to "f3" passes 1 arguments, and it takes 3
#include <metal_stdlib>
using namespace metal;
float f(float a, float b = 1.0f, float c = 2.0f) { return a + b + c; }
float f3(float a, float b, float c) { return a + b + c; }
kernel void k(device float* out [[buffer(0)]], uint i [[thread_position_in_grid]])
{ out[i] = f(1.0f) + f3(1.0f); }
