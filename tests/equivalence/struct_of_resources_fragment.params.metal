#include <metal_stdlib>
using namespace metal;

fragment float4 f(float4 p [[position]], texture2d<float> m_color, sampler m_linear [[sampler(2)]],
	constant float4* m_tint, constant float4* bias [[buffer(0)]])
{
	return m_color.sample(m_linear, p.xy) * m_tint[0] + bias[0];
}
