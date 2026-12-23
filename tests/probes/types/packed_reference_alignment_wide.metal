// EXPECT: valid
// DISASM-MATCH: OpLoad %v2float %[0-9A-Za-z_]+ Aligned 4
// DISASM-MATCH: OpLoad %v4float %[0-9A-Za-z_]+ Aligned 4
// DISASM-MATCH: OpLoad %v2int %[0-9A-Za-z_]+ Aligned 4
// DISASM-MATCH: OpLoad %v3uint %[0-9A-Za-z_]+ Aligned 4
// DISASM-MATCH: OpLoad %v4int %[0-9A-Za-z_]+ Aligned 4
// DISASM-MATCH: OpLoad %v2long %[0-9A-Za-z_]+ Aligned 8
// DISASM-MATCH: OpLoad %v3float %[0-9A-Za-z_]+ Aligned 16
// DISASM-NO-MATCH: OpLoad %(v2float|v4float|v2int|v3uint|v4int) %[0-9A-Za-z_]+ Aligned (8|16)
//
// MSL 4.1 section 2.2.3: packed int and float vectors are 4-aligned through a
// reference, while an unpacked float3 reference stays 16-aligned (#523).
#include <metal_stdlib>
using namespace metal;

kernel void packed_reference_alignment_wide(constant packed_float2& f2 [[buffer(0)]],
                                            constant packed_float4& f4 [[buffer(1)]],
                                            constant packed_int2& i2 [[buffer(2)]],
                                            constant packed_uint3& u3 [[buffer(3)]],
                                            constant packed_int4& i4 [[buffer(4)]],
                                            constant float3& unpacked [[buffer(5)]],
                                            device float* o [[buffer(6)]],
                                            constant packed_long2& l2 [[buffer(7)]])
{
	float2 a = f2;
	float4 b = f4;
	int2 c = i2;
	uint3 d = u3;
	int4 e = i4;
	long2 g = l2;
	o[0] = a.x + b.y + float(c.x) + float(d.y) + float(e.z) + float(g.x) + unpacked.x;
}
