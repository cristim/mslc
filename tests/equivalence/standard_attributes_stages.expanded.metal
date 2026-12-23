// standard_attributes_stages.macro.metal with every standard attribute taken out.
#include <metal_stdlib>
using namespace metal;

constant bool useFirst [[function_constant(0)]];
constant bool useSecond [[function_constant(5)]];

struct VertexIn {
	float4 position [[attribute(0)]];
	float2 uv [[attribute(1)]];
};

struct Varyings {
	float4 position [[position]];
	float2 uv [[user(locn0)]];
	float shade [[user(locn1)]];
	uint id [[flat]];
};

struct Targets {
	float4 first [[color(0)]];
	float4 second [[color(1)]];
};

[[vertex]] Varyings vs(VertexIn in [[stage_in]], uint id [[vertex_id]]) {
	Varyings out;
	out.position = in.position;
	out.uv = in.uv;
	out.shade = 1.0f;
	out.id = id;
	return out;
}

[[fragment, early_fragment_tests]] Targets fs(Varyings in [[stage_in]],
	texture2d<float> tex [[texture(2)]],
	sampler samp [[sampler(1)]],
	texture2d<float> other [[texture(3)]]) {
	Targets out;
	out.first = tex.sample(samp, in.uv) * in.shade;
	out.second = other.read(uint2(in.id, 0));
	return out;
}

[[kernel, max_total_threads_per_threadgroup(64)]] void k(
	device uint *o [[buffer(0)]],
	threadgroup uint *scratch [[threadgroup(1)]],
	constant uint &x [[buffer(3), function_constant(useFirst)]],
	uint g [[thread_position_in_grid]]) {
	scratch[0] = useSecond ? 1 : 2;
	o[g] = scratch[0];
	if (useFirst) {
		o[g] += x;
	}
}
