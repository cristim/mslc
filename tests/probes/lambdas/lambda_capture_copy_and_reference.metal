// EXPECT: valid
// DISASM-MATCH: OpTypeStruct %float
// DISASM-NOT: OpTypeStruct %int
// DISASM-MATCH: OpFunctionParameter %_ptr_Function_int
// DISASM-NOT: OpFunctionParameter %_ptr_Function_float
// DISASM-MATCH: OpFunctionCall %float
//
// A copy is taken when the lambda is created, a reference is read when it is called ([expr.prim.lambda.capture]):
// named captures, an init-capture, and a reference written through. Values: tests/diffcheck/kernel/lambdas.metal.
#include <metal_stdlib>
using namespace metal;
kernel void k(device float* out [[buffer(0)]], uint i [[thread_position_in_grid]])
{
	float a = float(i);
	int b = int(i);
	int sum = 0;
	auto copy = [a] { return a; };
	auto seen = [&b] { return b; };
	auto add = [&sum, a, n = a + 1.0f](float x) { sum += int(x + a + n); };
	a = 100.0f;
	b = 100;
	add(1.0f);
	add(2.0f);
	out[i] = copy() + float(seen() + sum);
}
