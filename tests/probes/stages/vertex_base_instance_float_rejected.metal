// EXPECT: error type 'float' is not valid for attribute 'base_instance'
// Apple: type 'float' is not valid for attribute 'base_instance'.
#include <metal_stdlib>
using namespace metal;
vertex float4 v(float i [[base_instance]]) { return float4(float4(i).x, 0.0f, 0.0f, 1.0f); }
