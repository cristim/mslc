// standard_attributes on resources, stage interfaces and function constants: the same module as
// standard_attributes_stages.expanded.metal, which is this program without them (C++17 [dcl.attr]).
#include <metal_stdlib>
using namespace metal;

[[maybe_unused]] constant bool useFirst [[function_constant(0)]] [[maybe_unused]];
constant bool useSecond [[function_constant(5), maybe_unused]];

struct VertexIn {
	float4 position [[attribute(0), maybe_unused]];
	[[maybe_unused]] float2 uv [[attribute(1)]];
};

struct Varyings {
	float4 position [[position]] [[maybe_unused]];
	[[maybe_unused]] float2 uv [[user(locn0)]];
	float shade [[user(locn1)]] [[deprecated]];
	uint id [[flat, maybe_unused]];
};

struct Targets {
	float4 first [[color(0)]] [[maybe_unused]];
	[[maybe_unused]] float4 second [[color(1)]];
};

[[vertex, maybe_unused]] Varyings vs(VertexIn in [[stage_in]] [[maybe_unused]], [[maybe_unused]] uint id [[vertex_id]]) {
	Varyings out;
	out.position = in.position;
	out.uv = in.uv;
	out.shade = 1.0f;
	out.id = id;
	return out;
}

[[fragment, early_fragment_tests, nodiscard]] Targets fs(Varyings in [[stage_in]] [[maybe_unused]],
	[[maybe_unused]] texture2d<float> tex [[texture(2)]],
	sampler samp [[sampler(1)]] [[maybe_unused]],
	texture2d<float> other [[texture(3), maybe_unused]]) {
	Targets out;
	out.first = tex.sample(samp, in.uv) * in.shade;
	out.second = other.read(uint2(in.id, 0));
	return out;
}

[[kernel, max_total_threads_per_threadgroup(64), maybe_unused]] void k(
	[[maybe_unused]] device uint *o [[buffer(0)]],
	threadgroup uint *scratch [[threadgroup(1)]] [[maybe_unused]],
	constant uint &x [[buffer(3), function_constant(useFirst), maybe_unused]],
	uint g [[thread_position_in_grid]] [[maybe_unused]]) {
	scratch[0] = useSecond ? 1 : 2;
	o[g] = scratch[0];
	if (useFirst) {
		o[g] += x;
	}
}
