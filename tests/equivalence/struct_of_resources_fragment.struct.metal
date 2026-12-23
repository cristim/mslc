#include <metal_stdlib>
using namespace metal;
// MSL specification 2.12.2, in a fragment function.
struct Material { texture2d<float> color; sampler linear [[sampler(2)]]; constant float4* tint; };

fragment float4 f(float4 p [[position]], Material m, constant float4* bias [[buffer(0)]])
{
	return m.color.sample(m.linear, p.xy) * m.tint[0] + bias[0];
}
