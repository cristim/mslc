// EXPECT error (whole copy of an argument buffer struct through casts; the 8 placeholder bytes must not be copied as a value)
#include <metal_stdlib>
using namespace metal;
struct R { texture2d<float> t; float v; };
kernel void k(device uint* a [[buffer(0)]], device uint* b [[buffer(1)]]) { *(device R*)a = *(device R*)b; }
