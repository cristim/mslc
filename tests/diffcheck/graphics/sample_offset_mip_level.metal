// RUN: vertex=vs fragment=fs cases=1
// DIFFCHECK-POSITION: pos
// DIFFCHECK-MIPS: t 3
// A computed texel offset on an implicit sample of a texture of three levels: the coordinate comes from the pixel
// position, so the derivatives pick level 0, 1 or 2 and every sample lands on a texel centre.
#include <metal_stdlib>
using namespace metal;
struct VIn { float4 pos [[attribute(0)]]; };
struct VOut { float4 pos [[position]]; uint tri [[flat]]; };
vertex VOut vs(VIn in [[stage_in]], uint vid [[vertex_id]]) {
	VOut o;
	o.pos = in.pos;
	o.tri = vid / 3u;
	return o;
}
fragment float4 fs(VOut in [[stage_in]], texture2d<float> t [[texture(0)]]) {
	constexpr sampler s(address::repeat, filter::nearest, mip_filter::nearest);
	int2 off = int2(int(in.tri % 3u) - 1, 1);
	float scale = float(1u << (in.tri % 3u)) * 0.25f;
	float2 uv = in.pos.xy * scale;
	// A bias that differs inside the quad: the derivatives must not see the shift it moves. Both samples are taken
	// by every pixel, so their implicit derivatives are defined, and every other row keeps the biased one.
	float b = float(uint(in.pos.x) & 1u);
	float4 biased = t.sample(s, uv, bias(b), off);
	float4 plain = t.sample(s, uv, off);
	return (uint(in.pos.y) & 1u) != 0u ? biased : plain;
}
