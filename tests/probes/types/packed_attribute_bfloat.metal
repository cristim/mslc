// Unaligned bfloat and bfloat vector members in a __attribute__((packed)) struct round-trip through byte slots.
// EXPECT: valid
#include <metal_stdlib>
using namespace metal;
struct __attribute__((packed)) S { char c; bfloat b; bfloat2 v; };
kernel void k(device S *s [[buffer(0)]], device float *out [[buffer(1)]], uint i [[thread_position_in_grid]]) {
    S copy = s[i];
    s[i].b = bfloat(float(copy.b) + 1.0f);
    s[i].v = bfloat2(float(copy.v.x), float(copy.v.y) + 2.0f);
    out[i] = float(s[i].b) + float(s[i].v.x) + float(s[i].v.y);
}
