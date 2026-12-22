// EXPECT: valid
// DISASM-CAPTURE: OpAccessChain %_ptr_Uniform_[0-9A-Za-z_]+ %[0-9A-Za-z_]+ %uint_0[_0-9]*[^%=]+(%[0-9A-Za-z_]+) = OpLoad
// DISASM-CAPTURE: OpAccessChain %_ptr_Uniform_[0-9A-Za-z_]+ %[0-9A-Za-z_]+ %uint_1[_0-9]*[^%=]+(%[0-9A-Za-z_]+) = OpLoad
// DISASM-CAPTURE: OpAccessChain %_ptr_Uniform_[0-9A-Za-z_]+ %[0-9A-Za-z_]+ %uint_3[_0-9]*[^%=]+(%[0-9A-Za-z_]+) = OpLoad
// DISASM-CAPTURE: OpAccessChain %_ptr_Uniform_[0-9A-Za-z_]+ %[0-9A-Za-z_]+ %uint_7[_0-9]*[^%=]+(%[0-9A-Za-z_]+) = OpLoad
// DISASM-MATCH-CAPTURED: OpLoad %v3float $1 Aligned 4
// DISASM-MATCH-CAPTURED: OpLoad %v3float $2 Aligned 16
// DISASM-MATCH-CAPTURED: OpLoad %v3float $3 Aligned 4
// DISASM-MATCH-CAPTURED: OpStore $4 %[0-9A-Za-z_]+ Aligned 4
//
// MSL 4.1 section 2.2.3: the packed references are block members 0, 3 and 7 and
// [[buffer(9)]], 2 and 6, among unpacked, pointer and gated buffers, so the
// alignment has to follow the member and not the Metal index (#523).
#include <metal_stdlib>
using namespace metal;
constant bool on [[function_constant(0)]];
struct S { packed_float3 a; float3 b; };
kernel void packed_reference_alignment_member_index(constant packed_float3& p1 [[buffer(9)]], constant float3& f [[buffer(0)]], device float3* g [[buffer(1), function_constant(on)]],
	constant packed_float3& p2 [[buffer(2)]], constant S& s [[buffer(3)]], constant float4x4& m [[buffer(4)]], constant bool3& b [[buffer(5)]],
	device packed_float3& p3 [[buffer(6)]], device float* o [[buffer(7)]], uint i [[thread_position_in_grid]])
{
	float3 v = p1;
	v += f;
	if (on) { g[i] = v; }
	v += p2;
	v += s.a;
	v += s.b;
	v += m[1].xyz;
	p3 = b.x ? v : f;
	o[i] = v.x;
}
