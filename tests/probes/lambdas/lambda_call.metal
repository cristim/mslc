// EXPECT: valid
// DISASM-MATCH: OpFunctionCall %float
// DISASM-MATCH: OpFunctionCall %int
// DISASM-MATCH: OpFunctionCall %void
// DISASM-MATCH: OpConvertFToS %int
// DISASM: OpConstant %float 2.5
//
// Lambdas with no captures ([expr.prim.lambda]): held in an auto variable and called twice, copied, called
// where it is written, with a deduced and with a written return type, with no parameter list, and returning
// nothing.
#include <metal_stdlib>
using namespace metal;
kernel void k(device float* out [[buffer(0)]], uint i [[thread_position_in_grid]])
{
	auto scale = [](float x) { return x * 2.5f; };
	auto cut = [](float x) -> int { return x; };
	auto one = [] { return 1; };
	auto copy = scale;
	[](device float* o) { o[1] = 4.0f; }(out);
	out[i] = scale(float(i)) + scale(1.0f) + copy(2.0f) + float(cut(float(i))) + float(one())
		+ [](float a, float b = 3.0f) -> decltype(a - b) { return a - b; }(float(i));
}
