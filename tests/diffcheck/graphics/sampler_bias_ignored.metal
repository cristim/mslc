// RUN: vertex=vs fragment=fs cases=2
// DIFFCHECK-POSITION: pos
// DIFFCHECK-MIPS: vt 3
// DIFFCHECK-MIPS: ft 3
// Where a constexpr sampler's bias (MSL 2.10) is not added: any sample in a vertex function, and level() or gradients
// in a fragment function.
#include <metal_stdlib>
using namespace metal;
struct VIn { float4 pos [[attribute(0)]]; };
struct VOut { float4 pos [[position]]; float4 samp [[flat]]; };
constexpr sampler s(address::repeat, filter::nearest, mip_filter::nearest, bias(1.0f));
vertex VOut vs(VIn in [[stage_in]], uint vid [[vertex_id]], texture2d<float> vt [[texture(0)]]) {
	VOut o;
	o.pos = in.pos;
	uint tri = vid / 3u;
	float2 uv = float2(0.125f, 0.625f);
	o.samp = (tri & 3u) == 0u ? vt.sample(s, uv)
	       : (tri & 3u) == 1u ? vt.sample(s, uv, level(1.0f))
	       : (tri & 3u) == 2u ? vt.sample(s, uv, bias(1.0f))
	       : vt.sample(s, uv, gradient2d(float2(0.25f, 0.0f), float2(0.0f, 0.25f)));
	return o;
}
struct FOut { float4 c0 [[color(0)]]; float4 c1 [[color(1)]]; float4 c2 [[color(2)]]; };
fragment FOut fs(VOut in [[stage_in]], texture2d<float> ft [[texture(0)]]) {
	float2 uv = in.pos.xy * 0.25f;
	FOut o;
	o.c0 = in.samp;
	o.c1 = ft.sample(s, uv, level(0.0f)) + ft.sample(s, uv, level(1.0f)) * 0.5f;
	o.c2 = ft.sample(s, uv, gradient2d(float2(0.25f, 0.0f), float2(0.0f, 0.25f)));
	return o;
}
