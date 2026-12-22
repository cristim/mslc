// EXPECT: error, or [[id]] honoured: nested [[id]] is not silently dropped
#include <metal_stdlib>
using namespace metal;
struct In { texture2d<float> a [[id(3)]]; };
struct Out { In in; };
kernel void k(Out r, device float* o [[buffer(0)]]) { o[0] = r.in.a.read(uint2(0)).x; }
