// EXPECT: is-helper read before and after the discard are two separate OpIsHelperInvocationEXT; HelperInvocation input absent
#include <metal_stdlib>
using namespace metal;
struct I { float4 p [[position]]; float2 uv; };
static bool q() { return quad_is_helper_thread(); }
fragment float4 fs(I i [[stage_in]]) { bool a = simd_is_helper_thread(); if (i.p.x > 3) discard_fragment(); bool b = simd_is_helper_thread(); return float4(a, b, q(), 1); }
