// EXPECT: error type 'float' is not valid for attribute 'base_vertex'
// Apple: type 'float' is not valid for attribute 'base_vertex'.
#include <metal_stdlib>
using namespace metal;
vertex float4 v(float i [[base_vertex]]) { return float4(float4(i).x, 0.0f, 0.0f, 1.0f); }
