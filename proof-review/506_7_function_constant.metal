// EXPECT: a float function constant is not a literal: its conversion is guarded
#include <metal_stdlib>
using namespace metal;
constant float fc [[function_constant(0)]];
kernel void k(device int* o [[buffer(0)]], device float* f [[buffer(1)]], device half* h [[buffer(2)]]) {
o[0]=int(fc); o[1]=int(fc + 1.0f);
}
