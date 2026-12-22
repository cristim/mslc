// EXPECT: error type 'float' is not valid for attribute 'instance_id'
// Apple: type 'float' is not valid for attribute 'instance_id'.
#include <metal_stdlib>
using namespace metal;
vertex float4 v(float i [[instance_id]]) { return float4(float4(i).x, 0.0f, 0.0f, 1.0f); }
