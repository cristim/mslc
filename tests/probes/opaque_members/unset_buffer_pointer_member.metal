// EXPECT: valid
// A struct of resources is passed on with device and constant pointers that were never assigned. Dawn does so for a
// fragment shader that has no use for the constant buffer of its vertex shader.
#include <metal_stdlib>
using namespace metal;
struct Block { uint4 words[1]; };
struct Io {
	sampler smp;
	texture2d<float> tex;
	const constant Block* block;
	device float* out;
	device atomic_uint* count;
};
static float4 color(Io io, float2 at) { return io.tex.sample(io.smp, at); }
static float4 shade(Io io, float2 at) { return color(io, at) * color(io, at.yx); }
static float4 scaled(Io io, float2 at) { return color(io, at) * float4(io.block->words[0]); }
fragment float4 f(float4 at [[position]], sampler smp [[sampler(0)]], texture2d<float> tex [[texture(0)]],
	const constant Block* block [[buffer(0)]]) {
	const Io none = Io{.smp = smp, .tex = tex};
	Io some;
	some.smp = smp;
	some.tex = tex;
	some.block = block;
	return shade(none, at.xy) + scaled(some, at.xy);
}
