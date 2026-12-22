// EXPECT: valid
// DISASM-MATCH: OpTypeStruct %float
// DISASM-MATCH: OpFunctionCall %float
//
// A copy is taken when the lambda is created, a reference is read when it is called ([expr.prim.lambda.capture]):
// named captures, an init-capture, and a reference written through. Values: tests/diffcheck/kernel/lambdas.metal.
#include <metal_stdlib>
using namespace metal;
kernel void k(device float* out [[buffer(0)]], uint i [[thread_position_in_grid]])
{
	float a = float(i);
	float sum = 0.0f;
	auto copy = [a] { return a; };
	auto seen = [&a] { return a; };
	auto add = [&sum, a, n = a + 1.0f](float x) { sum += x + a + n; };
	a = 100.0f;
	add(1.0f);
	add(2.0f);
	out[i] = copy() + seen() + sum;
}
