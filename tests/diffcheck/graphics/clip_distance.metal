// RUN: vertex=vs fragment=fs cases=2
// DIFFCHECK-POSITION: pos
// A vertex output with a float[2] [[clip_distance]] field: the fragments where either interpolated
// distance is negative are clipped away. The distances are the position's own coordinates, so the
// image keeps one quadrant of whatever the primitives cover, and a wrong BuiltIn, order or count shows.
#include <metal_stdlib>
using namespace metal;
struct VIn { float4 pos [[attribute(0)]]; };
struct VOut {
	float4 position [[position]];
	float clip [[clip_distance]] [2];
};
vertex VOut vs(VIn in [[stage_in]]) {
	VOut o;
	o.position = in.pos;
	o.clip[0] = in.pos.x;
	o.clip[1] = in.pos.y;
	return o;
}
fragment float4 fs() { return float4(0.25, 0.5, 0.75, 0.125); }
