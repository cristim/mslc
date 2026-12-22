// EXPECT error (whole copy through pointer locals; textures only, so before this change the cast was refused)
#include <metal_stdlib>
using namespace metal;
struct R { array<texture2d<float>, 2> t; sampler s; };
kernel void k(device uint* a [[buffer(0)]], constant uint* b [[buffer(1)]]) { device R* d = (device R*)a; constant R* s = (constant R*)b; *d = *s; }
