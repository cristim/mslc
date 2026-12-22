// EXPECT: error type 'uint &' is not valid for attribute 'instance_id'
// Apple: type 'uint &' is not valid for attribute 'instance_id'.
#include <metal_stdlib>
using namespace metal;
vertex float4 v(thread uint& i [[instance_id]]) { return float4(float(i), 0.0f, 0.0f, 1.0f); }
