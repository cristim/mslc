// EXPECT valid: argument buffer member and direct texture through one nested helper; a second entry point has no texture flags block of its own
#include <metal_stdlib>
using namespace metal;
struct A { texture2d<float, access::write> t [[id(0)]]; array<texture2d<float, access::write>, 3> m [[id(1)]]; };
void put(texture2d<float, access::write> t, uint2 p) { t.write(float4(0.5), p); }
void nest(texture2d<float, access::write> t, uint2 p) { put(t, p); }
kernel void k(texture2d<float, access::write> b [[texture(2)]], constant A& a [[buffer(0)]], uint2 p [[thread_position_in_grid]]) {
  nest(b, p); nest(a.t, p); nest(a.m[1], p); nest(a.m[p.x % 3], p);
}
kernel void onlyArgumentBuffer(constant A& a [[buffer(0)]], uint2 p [[thread_position_in_grid]]) { nest(a.t, p); }
