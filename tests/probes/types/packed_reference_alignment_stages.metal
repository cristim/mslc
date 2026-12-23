// EXPECT: valid
// DISASM-MATCH: OpLoad %v3float %[0-9A-Za-z_]+ Aligned 4
// DISASM-MATCH: OpLoad %v3half %[0-9A-Za-z_]+ Aligned 2
// DISASM-MATCH: OpLoad %v2float %[0-9A-Za-z_]+ Aligned 4
// DISASM-NO-MATCH: OpLoad %(v3float|v3half|v2float) %[0-9A-Za-z_]+ Aligned (8|16)
//
// MSL 4.1 section 2.2.3: packed vector references in vertex and fragment
// functions (#523).
#include <metal_stdlib>
using namespace metal;

struct Varyings {
	float4 position [[position]];
	float3 colour;
};

vertex Varyings packed_reference_vertex(constant packed_float3& p [[buffer(0)]],
                                        constant packed_half3& h [[buffer(1)]])
{
	Varyings out;
	out.position = float4(float3(p), 1.0f);
	out.colour = float3(half3(h));
	return out;
}

fragment float4 packed_reference_fragment(Varyings in [[stage_in]],
                                          device packed_float3& d [[buffer(0)]],
                                          constant packed_float2& c [[buffer(1)]])
{
	d.x = 1.0f;
	return float4(float3(d) + float3(float2(c), 0.0f) + in.colour, 1.0f);
}
