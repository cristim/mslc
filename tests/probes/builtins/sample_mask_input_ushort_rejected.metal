// EXPECT: error which has to be a uint scalar
// Negative control: Apple reports "type 'ushort' is not valid for attribute 'sample_mask'".
#include <metal_stdlib>
using namespace metal;
struct In { float4 position [[position]]; };
fragment float4 f(In in [[stage_in]], ushort m [[sample_mask]]) { return float4(float(m)); }
