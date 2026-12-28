// EXPECT: error is used before it is assigned
#include <metal_stdlib>
using namespace metal;
struct Io { sampler smp; texture2d<float> tex; constant float4* tint; };
static float4 color(Io io, float2 at) { return io.tex.sample(io.smp, at); }
fragment float4 f(float4 at [[position]], sampler smp [[sampler(0)]], texture2d<float> tex [[texture(0)]]) {
	const Io io = Io{.smp = smp, .tex = tex};
	return color(io, at.xy) * *io.tint;
}
