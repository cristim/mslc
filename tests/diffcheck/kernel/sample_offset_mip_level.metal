// RUN: grid=48 local=16 cases=1
// DIFFCHECK-MIPS: t 3
// A computed texel offset on a texture of three levels, at level(l) and with gradients, and constant offsets that are
// not literals. Coordinates and offsets land on texel centres of each level.
#include <metal_stdlib>
using namespace metal;
constant int2 one = int2(1, 0);
kernel void k(texture2d<float> t [[texture(0)]], device float4 *lods [[buffer(0)]], device float4 *grads [[buffer(1)]],
              device float4 *fixed_ [[buffer(2)]], uint i [[thread_position_in_grid]]) {
	constexpr sampler s(address::repeat, filter::nearest, mip_filter::nearest);
	int2 off = int2(int(i % 3u) - 1, int(i / 3u % 3u) - 1);
	uint l = i / 9u % 3u;
	float g = float(1u << l) * 0.25f;
	// A third of a level either side of l, which rounds back to l, and past both ends, which clamps.
	lods[i] = t.sample(s, float2(0.125f, 0.625f), level(float(l) + ((i / 27u) & 1u ? 0.3f : -0.3f)), off);
	// Gradients of unequal length, the longer one first and second in turn: the longer picks the level.
	bool xLonger = (i / 27u & 1u) != 0u;
	float2 dx = float2(xLonger ? g : g * 0.25f, 0.0f), dy = float2(0.0f, xLonger ? g * 0.25f : g);
	grads[i] = t.sample(s, float2(0.125f, 0.625f), gradient2d(dx, dy), off);
	fixed_[i] = t.sample(s, float2(0.125f, 0.625f), level(float(l)), one * 2);
}
