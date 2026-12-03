// RUN: vertex=vs fragment=fs cases=2
// DIFFCHECK-POSITION: pos
// DIFFCHECK-GEOMETRY: 4,4 28,4 28,28 4,28
// DIFFCHECK-INDEXES: 0 1 2 0 2 3
// A quad drawn as two triangles; the fragment returns its [[primitive_id]], so the lower right triangle is
// 0 and the upper left one is 1, and a wrong BuiltIn, a missing Flat or a mixed-up primitive shows.
#include <metal_stdlib>
using namespace metal;
struct VIn { float2 pos [[attribute(0)]]; };
struct VOut { float4 pos [[position]]; };
vertex VOut vs(VIn in [[stage_in]]) {
	VOut o;
	o.pos = float4(in.pos, 0.5f, 1.0f);
	return o;
}
fragment uint4 fs(VOut in [[stage_in]], uint prim [[primitive_id]]) { return uint4(prim + 1u, 7u, 0u, 1u); }
