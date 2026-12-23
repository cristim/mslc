// RUN: grid=48 local=16 cases=1
// DIFFCHECK-MIPS: a 3
// DIFFCHECK-MIPS: v 3
// A computed texel offset on 2D array and 3D textures of three levels: every sample starts at a texel centre of the
// level it names and moves by whole texels of that level, so it lands on a texel centre again.
#include <metal_stdlib>
using namespace metal;
kernel void k(texture2d_array<float> a [[texture(0)]],
              texture3d<float> v [[texture(1)]],
              device float4 *oa [[buffer(0)]],
              device float4 *ov [[buffer(1)]],
              uint i [[thread_position_in_grid]]) {
	constexpr sampler s(address::repeat, filter::nearest, mip_filter::nearest);
	uint lod = i % 3u;
	int2 off = int2(int(i % 5u) - 2, int(i % 7u) - 3);
	uint layer = (i / 3u) % a.get_array_size();
	float2 ua = float2(0.5f, 1.5f) / float2(float(a.get_width(lod)), float(a.get_height(lod)));
	oa[i] = a.sample(s, ua, layer, level(float(lod)), off);
	float3 uv = float3(0.5f, 1.5f, 0.5f) / float3(float(v.get_width(lod)), float(v.get_height(lod)), float(v.get_depth(lod)));
	ov[i] = v.sample(s, uv, level(float(lod)), int3(off, int((i / 9u) % 3u) - 1));
}
