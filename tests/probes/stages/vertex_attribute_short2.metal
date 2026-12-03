// EXPECT: valid
// DISASM-MATCH: OpVariable %_ptr_Input_v2int Input
// DISASM: OpSConvert
//
// A short2 attribute is read as the int2 Vulkan makes of a 16-bit signed format, and narrowed back (sign
// preserved) where the value is used.
#include <metal_stdlib>
using namespace metal;
struct In { short2 a [[attribute(0)]]; };
struct Out { float4 p [[position]]; };
vertex Out vertex_attribute_short2(In in [[stage_in]])
{
	Out o;
	o.p = float4(float2(in.a), 0.0, 1.0);
	return o;
}
