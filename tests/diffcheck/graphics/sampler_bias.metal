// RUN: vertex=vs fragment=fs cases=2
// DIFFCHECK-POSITION: pos
// DIFFCHECK-MIPS: ft 3
// A constexpr sampler's bias(b) (MSL 2.10) on samples that take the level from derivatives: uv advances one level-0
// texel per pixel of the 4x4 texture, so the level is 0 plus the sampler's bias, plus the call's where it gives one.
#include <metal_stdlib>
using namespace metal;
struct VIn { float4 pos [[attribute(0)]]; };
struct VOut { float4 pos [[position]]; };
vertex VOut vs(VIn in [[stage_in]]) {
	VOut o;
	o.pos = in.pos;
	return o;
}
struct FOut { float4 c0 [[color(0)]]; float4 c1 [[color(1)]]; };
fragment FOut fs(VOut in [[stage_in]], texture2d<float> ft [[texture(0)]]) {
	constexpr sampler one(address::repeat, filter::nearest, mip_filter::nearest, bias(1.0f));
	constexpr sampler two(address::repeat, filter::nearest, mip_filter::nearest, bias(2));
	float2 uv = in.pos.xy * 0.25f;
	FOut o;
	o.c0 = ft.sample(one, uv);
	o.c1 = ft.sample(two, uv) * 0.5f + ft.sample(two, uv, bias(-1.0f)) * 0.25f;
	return o;
}
