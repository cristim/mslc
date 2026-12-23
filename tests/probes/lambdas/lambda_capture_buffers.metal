// EXPECT: valid
// DISASM-MATCH: OpFunctionCall %void
//
// A buffer pointer, a texture and a struct in constant memory are named in the body as outside it.
#include <metal_stdlib>
using namespace metal;
struct P { float gain; };
kernel void k(device float* out [[buffer(0)]], constant float* in [[buffer(1)]], constant P& p [[buffer(2)]],
	texture2d<float, access::write> tex [[texture(0)]], uint i [[thread_position_in_grid]])
{
	auto store = [=](uint at) { out[at] = in[at] * p.gain; };
	auto paint = [&](float v) { tex.write(float4(v), uint2(i, 0)); };
	auto both = [=](uint at) { [&] { out[at] += in[at]; }(); };
	store(i);
	both(i);
	device float* const second = out;
	auto again = [second](uint at) { second[at] += 1.0f; };
	again(i);
	paint(out[i]);
}
