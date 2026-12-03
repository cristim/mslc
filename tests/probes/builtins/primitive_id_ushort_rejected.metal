// EXPECT: error which has to be a uint scalar
// Negative control: Apple reports "invalid type 'ushort' for input declaration with attribute 'primitive_id'".
#include <metal_stdlib>
using namespace metal;
struct In { float4 position [[position]]; };
fragment float4 f(In in [[stage_in]], ushort p [[primitive_id]]) { return float4(float(p)); }
