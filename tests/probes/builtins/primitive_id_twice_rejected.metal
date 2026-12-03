// EXPECT: error repeats [[primitive_id]], which a function takes once
// Negative control: Apple reports "declaration with attribute 'primitive_id' already specified".
#include <metal_stdlib>
using namespace metal;
struct In { float4 position [[position]]; };
fragment float4 f(In in [[stage_in]], uint a [[primitive_id]], uint b [[primitive_id]]) { return float4(float(a + b)); }
