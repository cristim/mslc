#include <metal_stdlib>
using namespace metal;

fragment float4 f(float4 p [[position]], texture2d<float> color, sampler linear [[sampler(2)]],
	constant float4* tint, constant float4* bias [[buffer(0)]])
{
	return color.sample(linear, p.xy) * tint[0] + bias[0];
}
