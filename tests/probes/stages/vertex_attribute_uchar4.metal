// EXPECT: valid
// DISASM-MATCH: OpVariable %_ptr_Input_v4uint Input
// DISASM: OpUConvert
//
// A uchar4 attribute is read as the uint4 Vulkan makes of an 8-bit unsigned format, and narrowed back
// (zero-extended) where the value is used.
#include <metal_stdlib>
using namespace metal;
struct In { uchar4 a [[attribute(0)]]; };
struct Out { float4 p [[position]]; };
vertex Out vertex_attribute_uchar4(In in [[stage_in]])
{
	Out o;
	o.p = float4(in.a);
	return o;
}
