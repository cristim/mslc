// EXPECT: helper shared by vertex, fragment and kernel: one capability and extension; the vertex and kernel copies are OpConstantFalse; no OpIsHelperInvocationEXT outside the fragment copy
#include <metal_stdlib>
using namespace metal;
struct I { float4 p [[position]]; float2 uv; };
static float q() { return quad_is_helper_thread() ? 1.0f : 0.0f; }
struct V { float4 p [[position]]; };
vertex V vs(uint v [[vertex_id]]) { V o; o.p = float4(q()); return o; }
fragment float4 fs(I i [[stage_in]]) { discard_fragment(); return float4(q()); }
kernel void ks(device float* o [[buffer(0)]]) { o[0] = q(); }
