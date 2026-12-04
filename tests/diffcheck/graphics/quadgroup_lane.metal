// RUN: vertex=vs fragment=fs cases=1
// DIFFCHECK-POSITION: pos
// DIFFCHECK-GEOMETRY: 4,4 28,4 28,28 4,28
// DIFFCHECK-INDEXES: 0 1 2 0 2 3
// The fragment returns its [[thread_index_in_quadgroup]] and, in .g, (x & 1) + 2 * (y & 1) from its position,
// the lane a 2x2 quad would give it. Apple and lavapipe agree on both.
#include <metal_stdlib>
using namespace metal;
struct VIn { float2 pos [[attribute(0)]]; };
struct VOut { float4 pos [[position]]; };
vertex VOut vs(VIn in [[stage_in]]) {
	VOut o;
	o.pos = float4(in.pos, 0.5f, 1.0f);
	return o;
}
fragment uint4 fs(VOut in [[stage_in]], uint ql [[thread_index_in_quadgroup]]) {
	uint expected = (uint(in.pos.x) & 1u) + 2u * (uint(in.pos.y) & 1u);
	return uint4(ql + 1u, expected + 1u, 0u, 1u);
}
