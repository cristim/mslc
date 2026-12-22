// EXPECT: valid
// DISASM-MATCH: OpFunctionCall %uint
// DISASM-MATCH: OpFunctionCall %float
// DISASM-MATCH: OpFunctionCall %int
// DISASM: OpConstant %uint 4
//
// A generic lambda (C++17 [expr.prim.lambda.closure]/3): one body for each set of argument types, the return type
// deduced for each. ushort + ushort is int, so sizeof of the third call is 4. clang++: 4, 3, 4.
#include <metal_stdlib>
using namespace metal;
kernel void k(device uint *o [[buffer(0)]]) {
	auto f = [](auto x) { return x + x; };
	o[0] = f(2u);
	o[1] = uint(f(1.5f));
	o[2] = sizeof(f(ushort(1)));
}
