// RUN: vertex=vs fragment=fs cases=2
// DIFFCHECK-POSITION: pos
// DIFFCHECK-GEOMETRY: 4,4 28,4 28,28 4,28
// DIFFCHECK-INDEXES: 0 1 2 0 3 2
// [[front_facing]] and [[primitive_id]] as [[stage_in]] fields. The two triangles of the quad wind opposite
// ways, so one is front facing and one is not, and a varying after the built-ins checks its Location holds.
#include <metal_stdlib>
using namespace metal;
struct VIn { float2 pos [[attribute(0)]]; };
struct VOut { float4 pos [[position]]; uint tag [[flat]]; };
struct FIn { float4 pos [[position]]; bool front [[front_facing]]; uint prim [[primitive_id]]; uint tag [[flat]]; };
vertex VOut vs(VIn in [[stage_in]]) {
	VOut o;
	o.pos = float4(in.pos, 0.5f, 1.0f);
	o.tag = 5u;
	return o;
}
fragment uint4 fs(FIn in [[stage_in]]) { return uint4(in.prim + 1u, in.front ? 2u : 3u, in.tag, 1u); }
