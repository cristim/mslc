// EXPECT: error has no memory layout
// Copying the bytes would move the data and not the texture.
#include <metal_stdlib>
using namespace metal;
struct R { texture2d<float> t; float v; };
kernel void k(device uint* a [[buffer(0)]], device uint* b [[buffer(1)]]) { *(device R*)a = *(device R*)b; }
