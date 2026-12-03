// EXPECT: error repeats [[sample_mask]], which a function takes once
// Negative control: Apple reports "declaration with attribute 'sample_mask' already specified".
#include <metal_stdlib>
using namespace metal;
struct In { float4 position [[position]]; };
fragment float4 f(In in [[stage_in]], uint a [[sample_mask]], uint b [[sample_mask]]) { return float4(float(a + b)); }
