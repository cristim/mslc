// EXPECT: error type 'uchar' is not valid for attribute 'vertex_id'
// Apple: type 'uchar' is not valid for attribute 'vertex_id'.
#include <metal_stdlib>
using namespace metal;
vertex float4 v(uchar i [[vertex_id]]) { return float4(float4(i).x, 0.0f, 0.0f, 1.0f); }
