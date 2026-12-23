// RUN: vertex=vs fragment=fs cases=1
// DIFFCHECK-POSITION: pos
// DIFFCHECK-GEOMETRY: 3,2 27,7 9,29
// The four pull-model methods (MSL 6.12) on a sloped triangle whose w differs per vertex, so perspective (a, xy of
// each target) and no_perspective (b, zw) differ, and a centre, an offset and their y directions give other values.
// Single-sampled: centroid and sample 0 are the pixel centre here. a and c are two inputs of one type with other
// values, chosen per pixel, so a method that reads the wrong one shows.
#include <metal_stdlib>
#include <metal_interpolate>
using namespace metal;
struct VIn { float2 pos [[attribute(0)]]; };
struct VOut { float4 pos [[position]]; float2 a; float2 b; float2 c; };
vertex VOut vs(VIn in [[stage_in]], uint i [[vertex_id]]) {
	VOut o;
	float w = 1.0 + 1.5 * float(i);
	o.pos = float4(in.pos * w, 0.5 * w, w);
	o.a = in.pos * 0.5 + 0.5;
	o.b = o.a;
	o.c = 1.0 - o.a;
	return o;
}
struct In {
	float4 pos [[position]];
	interpolant<float2, interpolation::perspective> a;
	interpolant<float2, interpolation::no_perspective> b;
	interpolant<float2, interpolation::perspective> c;
};
struct FOut { float4 atCenter [[color(0)]]; float4 atCentroid [[color(1)]]; float4 atSample [[color(2)]]; float4 atOffset [[color(3)]]; };
fragment FOut fs(In in [[stage_in]]) {
	FOut o;
	interpolant<float2, interpolation::perspective> a = in.pos.x < 14.0 ? in.a : in.c;
	o.atCenter = float4(a.interpolate_at_center(), in.b.interpolate_at_center());
	o.atCentroid = float4(a.interpolate_at_centroid(), in.b.interpolate_at_centroid());
	o.atSample = float4(a.interpolate_at_sample(0), in.b.interpolate_at_sample(0));
	o.atOffset = float4(a.interpolate_at_offset(float2(0.25, 0.8125)), in.b.interpolate_at_offset(float2(0.0, 0.9375)));
	return o;
}
