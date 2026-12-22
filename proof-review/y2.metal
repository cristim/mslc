// EXPECT valid : packed references first, between and after pointers, gated and unpacked buffers; v3float loads through f are Aligned 16, through p1, p2, p3 Aligned 4
#include <metal_stdlib>
using namespace metal;
constant bool on [[function_constant(0)]];
struct S { packed_float3 a; float3 b; };
kernel void y2(constant packed_float3& p1 [[buffer(9)]], constant float3& f [[buffer(0)]], device float3* g [[buffer(1), function_constant(on)]],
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
