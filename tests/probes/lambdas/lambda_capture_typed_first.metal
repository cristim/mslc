// EXPECT: valid
// DISASM-MATCH: OpTypeStruct %float %int
//
// The captures are typed before anything asks for the closure's type: in a declaration, a returned lambda and an
// argument of a call statement.
#include <metal_stdlib>
using namespace metal;
template <typename F> void apply_to(device float* o, F f) { o[0] = f(3.0f); }
auto adder(float x) { return [x](float y) { return x + y; }; }
kernel void k(device float* out [[buffer(0)]])
{
	float a = 1.0f;
	int b = 2;
	auto f = [a, b] { return a + b; };
	auto add = adder(2.0f);
	apply_to(out, [a](float x) { return x + a; });
	out[1] = f() + add(3.0f);
}
