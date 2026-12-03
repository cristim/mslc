// EXPECT: valid
// DISASM-CAPTURE: OpDecorate (%[A-Za-z_0-9]+) BuiltIn SampleMask
// DISASM-MATCH-CAPTURED: OpDecorate $1 Flat
// DISASM-MATCH: OpVariable %_ptr_Input__arr_uint_uint_1 Input
//
// [[sample_mask]] as a fragment parameter is the coverage mask. Vulkan's SampleMask input is an array of one
// uint, so the parameter is element 0.
#include <metal_stdlib>
using namespace metal;
struct In { float4 position [[position]]; };
fragment float4 f(In in [[stage_in]], uint m [[sample_mask]])
{
	return float4(float(m));
}
