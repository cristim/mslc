// EXPECT: valid
// DISASM-MATCH: OpFunctionCall %float
// DISASM: OpConstant %int 7
//
// [=] and [&] capture what the body names, not a constant usable without capture ([expr.prim.lambda.capture]/8),
// a program-scope name or a name the body declares; "[=, &x]" and "[&, x]" mix them.
#include <metal_stdlib>
using namespace metal;
constant float scale = 2.0f;
struct P { float x; float y; };
kernel void k(device float* out [[buffer(0)]], constant P& p [[buffer(1)]], uint i [[thread_position_in_grid]])
{
	const int seven = 7;
	float a = float(i);
	float b = 3.0f;
	float total = 0.0f;
	auto byCopy = [=] { return a * scale + float(seven) + p.x; };
	auto byRef = [&] { total += a + p.y; };
	auto mixedCopy = [=, &total] { float a = 5.0f; total += a + b; };
	auto mixedRef = [&, b] { total += b; return a; };
	auto pure = [] { return float(seven); };
	byRef();
	mixedCopy();
	out[i] = byCopy() + mixedRef() + pure() + total;
}
