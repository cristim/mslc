// EXPECT: valid
// DISASM-MATCH: OpLoad %v2half %[0-9A-Za-z_]+ Aligned 2
// DISASM-MATCH: OpLoad %v3half %[0-9A-Za-z_]+ Aligned 2
// DISASM-MATCH: OpLoad %v4half %[0-9A-Za-z_]+ Aligned 2
// DISASM-MATCH: OpStore %[0-9A-Za-z_]+ %[0-9A-Za-z_]+ Aligned 2
// DISASM-MATCH: OpLoad %v2short %[0-9A-Za-z_]+ Aligned 2
// DISASM-MATCH: OpLoad %v3ushort %[0-9A-Za-z_]+ Aligned 2
// DISASM-MATCH: OpLoad %v4short %[0-9A-Za-z_]+ Aligned 2
// DISASM-MATCH: OpLoad %v2char %[0-9A-Za-z_]+ Aligned 1
// DISASM-MATCH: OpLoad %v3uchar %[0-9A-Za-z_]+ Aligned 1
// DISASM-MATCH: OpLoad %v4char %[0-9A-Za-z_]+ Aligned 1
// DISASM-NO-MATCH: Aligned (4|8|16)
//
// MSL 4.1 section 2.2.3: packed half and short vectors are 2-aligned and packed
// char vectors 1-aligned through a reference (#523).
#include <metal_stdlib>
using namespace metal;

kernel void packed_reference_alignment_narrow(device packed_half2& h2 [[buffer(0)]],
                                              constant packed_half3& h3 [[buffer(1)]],
                                              constant packed_half4& h4 [[buffer(2)]],
                                              constant packed_short2& s2 [[buffer(3)]],
                                              constant packed_ushort3& s3 [[buffer(4)]],
                                              constant packed_short4& s4 [[buffer(5)]],
                                              constant packed_char2& c2 [[buffer(6)]],
                                              constant packed_uchar3& c3 [[buffer(7)]],
                                              constant packed_char4& c4 [[buffer(8)]],
                                              device half* o [[buffer(9)]],
                                              uint i [[thread_position_in_grid]])
{
	h2 = half2(h3.x, h4.y);
	short2 a = s2;
	ushort3 b = s3;
	short4 c = s4;
	char2 d = c2;
	uchar3 e = c3;
	char4 f = c4;
	o[i] = h2.x + half(a.x) + half(b.y) + half(c.z) + half(d.x) + half(e.y) + half(f.w);
}
