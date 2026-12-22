// EXPECT: valid
// DISASM-MATCH: OpLoad %v3float %[0-9A-Za-z_]+ Aligned 4
// DISASM-MATCH: OpStore %[0-9A-Za-z_]+ %[0-9A-Za-z_]+ Aligned 4
// DISASM-NOT: Aligned 16
//
// MSL 4.1 section 2.2.3: a packed_float3 is 4-aligned, also through a device or
// constant reference, so a buffer bound at an offset of 4 is well defined (#523).
#include <metal_stdlib>
using namespace metal;

static float byValue(packed_float3 v) { return v.x; }
static float byReference(constant packed_float3& v) { return v.y; }
static float byConstValue(const float3 v) { return v.z; }

kernel void packed_reference_alignment_float3(device packed_float3& d [[buffer(0)]],
                                              constant packed_float3& c [[buffer(1)]],
                                              device float* o [[buffer(2)]],
                                              uint i [[thread_position_in_grid]])
{
	float3 v = c;
	d = v;
	d.y = c.x;
	d[2] = c[1];
	d[i] = c[i];
	d.x += 1.0f;
	d[1] += 2.0f;
	d[i] += 3.0f;
	d += 1.0f;
	d.xz = float2(2.0f);
	device packed_float3& local = d;
	local.zyx = float3(c);
	o[0] = byValue(c) + byReference(c) + byConstValue(d) + c.zyx.x + local.x;
}
