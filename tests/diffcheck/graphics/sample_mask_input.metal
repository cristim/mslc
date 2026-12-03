// RUN: vertex=vs fragment=fs cases=2
// DIFFCHECK-POSITION: pos
// DIFFCHECK-GEOMETRY: 4,4 28,4 28,28 4,28
// DIFFCHECK-INDEXES: 0 1 2 0 2 3
// A single-sample target: every covered fragment's [[sample_mask]] input is 1, and the fragment returns it
// shifted, so a wrong BuiltIn or a mask read from the wrong element shows as another value.
#include <metal_stdlib>
using namespace metal;
struct VIn { float2 pos [[attribute(0)]]; };
struct VOut { float4 pos [[position]]; };
vertex VOut vs(VIn in [[stage_in]]) {
	VOut o;
	o.pos = float4(in.pos, 0.5f, 1.0f);
	return o;
}
fragment uint4 fs(VOut in [[stage_in]], uint mask [[sample_mask]]) { return uint4(mask + 3u, 7u, 0u, 1u); }
