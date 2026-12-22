// EXPECT valid in Metal: constant and const thread references to a vector and a derived constant; record any refusal.
#include <metal_stdlib>
using namespace metal;
constant float4 v [[function_constant(0)]];
constant float4 d = v * 2.0f;
static float4 a(constant float4& r) { return r; }
static float4 b(const thread float4& r) { return r; }
kernel void k(device float4* out [[buffer(0)]]) { out[0] = a(v) + b(d); }
