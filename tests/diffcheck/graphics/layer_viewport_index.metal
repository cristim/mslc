// RUN: vertex=vs fragment=fs cases=2
// DIFFCHECK-POSITION: pos
// A vertex output that writes [[render_target_array_index]] and [[viewport_array_index]] (both 0, the only
// layer and viewport a single-layer target has) and a fragment that reads them back through its stage_in
// struct. The image is the colour the fragment makes from the two values, so a wrong BuiltIn, a missing Flat
// or a Location left on either shows as a different colour or a rejected pipeline.
#include <metal_stdlib>
using namespace metal;
struct VIn { float4 pos [[attribute(0)]]; };
struct VOut {
	float4 position [[position]];
	uint layer [[render_target_array_index]];
	ushort viewport [[viewport_array_index]];
	float4 tint;
};
vertex VOut vs(VIn in [[stage_in]]) {
	VOut o;
	o.position = in.pos;
	o.layer = 0u;
	o.viewport = 0;
	o.tint = float4(0.25, 0.5, 0.75, 0.125);
	return o;
}
fragment float4 fs(VOut in [[stage_in]]) { return in.tint + float4(float(in.layer), float(in.viewport), 0.0, 0.0); }
