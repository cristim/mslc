// EXPECT: valid
// DISASM-MATCH: OpFunctionCall %float
//
// The same of a fragment's stage_in struct, a built-in and a color input.
#include <metal_stdlib>
using namespace metal;
struct V { float4 position [[position]]; float a; };
fragment float4 fs(V in [[stage_in]], bool front [[front_facing]], float4 below [[color(0)]])
{
	auto sum = [&] { in.a += 1.0f; return in.a + in.position.x + below.x + (front ? 1.0f : 0.0f); };
	float total = sum();
	return float4(total + in.a);
}
