// EXPECT: error type 'uint2' is not valid for attribute 'instance_id'
// MSL 5.2.3.1 lists ushort or uint only; this type was not measured on Apple.
#include <metal_stdlib>
using namespace metal;
vertex float4 v(uint2 i [[instance_id]]) { return float4(float4(i).x, 0.0f, 0.0f, 1.0f); }
