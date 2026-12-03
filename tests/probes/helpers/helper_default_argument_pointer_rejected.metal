// EXPECT: error a default argument on the pointer, array, texture, sampler or non-const reference parameter "p"
#include <metal_stdlib>
using namespace metal;
float f(thread float* p = nullptr) { return 1.0f; }
kernel void k(device float* out [[buffer(0)]], uint i [[thread_position_in_grid]])
{ out[i] = f(nullptr); }
