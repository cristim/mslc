// EXPECT: valid
// DISASM-MATCH: OpFunctionCall %void
//
// What an outer lambda captured by parameter (a buffer pointer, a texture, a sampler) an inner one captures in the
// same way, through three levels and under a local that shadows the name.
#include <metal_stdlib>
using namespace metal;
kernel void k(device float* out [[buffer(0)]], constant float* in [[buffer(1)]], texture2d<float> tex [[texture(0)]],
	sampler s [[sampler(0)]], uint i [[thread_position_in_grid]])
{
	auto copyInCopy = [=] { [=] { out[i] = in[i]; }(); };
	auto namedInReference = [&] { [out, i] { out[i] += 1.0f; }(); };
	auto sampled = [=] { [&] { out[i] += tex.sample(s, float2(0.5f)).x; }(); };
	auto deep = [=] { [&] { [=] { out[i] += in[i]; }(); }(); };
	auto shadowing = [=] {
		[&] {
			constant float* other = in;
			device float* out2 = out;
			{ float out = other[i]; out2[i] += out; }
		}();
		out[i] += 1.0f;
	};
	copyInCopy();
	namedInReference();
	sampled();
	deep();
	shadowing();
}
