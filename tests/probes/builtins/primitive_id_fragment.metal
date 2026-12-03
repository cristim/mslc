// EXPECT: valid
// DISASM: OpCapability Geometry
// DISASM-CAPTURE: OpDecorate (%[A-Za-z_0-9]+) BuiltIn PrimitiveId
// DISASM-MATCH-CAPTURED: OpDecorate $1 Flat
//
// [[primitive_id]] is the fragment's primitive index. Vulkan's PrimitiveId in a fragment shader needs the
// Geometry capability, and an integer fragment input is Flat.
#include <metal_stdlib>
using namespace metal;
struct In { float4 position [[position]]; };
fragment float4 f(In in [[stage_in]], uint p [[primitive_id]])
{
	return float4(float(p));
}
