// RUN: vertex=vs fragment=fs cases=1
// DIFFCHECK-POSITION: pos
// DIFFCHECK-GEOMETRY: 3,2 27,7 9,29
// A thread that writes its pixel is never a helper, but a quad on the triangle's ragged edge has helpers in it,
// so a neighbour's flag (a quad swap, in which helpers take part) shows where they are. A constant false (or true) for the flag changes the edge pixels.
#include <metal_stdlib>
using namespace metal;
struct VIn { float4 pos [[attribute(0)]]; };
struct VOut { float4 pos [[position]]; };
vertex VOut vs(VIn in [[stage_in]]) { VOut o; o.pos = in.pos; return o; }
fragment uint4 fs(VOut in [[stage_in]]) {
	uint helper = quad_is_helper_thread() ? 1u : 0u;
	return uint4(helper, quad_shuffle_xor(helper, 1u), quad_shuffle_xor(helper, 2u), quad_shuffle_xor(helper, 3u));
}
