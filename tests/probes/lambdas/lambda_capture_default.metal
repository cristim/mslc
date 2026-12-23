// EXPECT: valid
// DISASM-MATCH: OpFunctionCall %float
// DISASM: OpConstant %int 7
// DISASM-MATCH: OpFunctionParameter %_ptr_Function_int
// DISASM-MATCH: OpFunctionParameter %_ptr_Function_half
// DISASM-NOT: OpFunctionParameter %_ptr_Function_float
// DISASM-NOT: OpFunctionParameter %_ptr_Function_uint
// DISASM-NOT: OpTypeStruct %half
// DISASM-NOT: OpTypeStruct %int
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
	uint b = i + 3;
	half d = half(a);
	int total = 0;
	auto byCopy = [=] { return a * scale + float(seven) + p.x; };
	auto byRef = [&] { total += int(p.y); };
	auto mixedCopy = [=, &total] { float a = 5.0f; total += int(a) + int(b); };
	auto mixedRef = [&, b] { total += int(b); return d; };
	auto pure = [] { return float(seven); };
	byRef();
	mixedCopy();
	out[i] = byCopy() + float(mixedRef()) + pure() + float(total);
}
