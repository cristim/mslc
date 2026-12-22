// EXPECT: valid
// A pointer two structs below the argument buffer, also in an array.
#include <metal_stdlib>
using namespace metal;
struct P { device float *p; };
struct Q { P a[2]; P b; float k; };
struct T { texture2d<float> t; Q a; Q m[2]; };
kernel void k(constant T &s [[buffer(0)]], device float *o [[buffer(1)]], uint i [[thread_position_in_grid]]) {
    o[0] = s.a.a[1].p[1] + s.a.b.p[0] + s.m[i].b.p[2] + s.a.k + s.t.read(uint2(0)).x;
}
