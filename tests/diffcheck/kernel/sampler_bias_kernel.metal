// RUN: grid=16 local=16 cases=2
// DIFFCHECK-MIPS: t 3
// A constexpr sampler's bias (MSL 2.10) in a kernel, which has no derivatives: a plain sample, level(), gradients and
// the call's own bias each read the level they would without it. "control" reads levels 0 to 2 with no bias.
#include <metal_stdlib>
using namespace metal;
kernel void k(texture2d<float> t [[texture(0)]],
              device float4 *plain [[buffer(0)]],
              device float4 *atLevel [[buffer(1)]],
              device float4 *gradients [[buffer(2)]],
              device float4 *callBias [[buffer(3)]],
              device float4 *control [[buffer(4)]],
              uint i [[thread_position_in_grid]]) {
	constexpr sampler s(address::repeat, filter::nearest, mip_filter::nearest, bias(1.0f));
	constexpr sampler none(address::repeat, filter::nearest, mip_filter::nearest);
	float2 uv = (float2(i & 3u, i >> 2) + 0.5f) * 0.25f;
	plain[i] = t.sample(s, uv);
	atLevel[i] = t.sample(s, uv, level(float(i & 1u)));
	gradients[i] = t.sample(s, uv, gradient2d(float2(0.25f, 0.0f), float2(0.0f, 0.25f)));
	callBias[i] = t.sample(s, uv, bias(float(i & 1u)));
	control[i] = t.sample(none, uv, level(float(i % 3u)));
}
