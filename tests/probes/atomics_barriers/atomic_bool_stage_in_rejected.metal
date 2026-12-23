// EXPECT: error is an atomic_bool, which does not pass between stages
// An atomic is not a stage input.
#include <metal_stdlib>
using namespace metal;
struct V { float4 p [[position]]; atomic_bool b [[flat]]; };
fragment float4 k(V v [[stage_in]]) { return float4(1); }
