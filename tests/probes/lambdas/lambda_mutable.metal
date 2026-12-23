// EXPECT: valid
// DISASM-MATCH: OpFunctionCall %int
// DISASM-MATCH: OpTypeStruct %int
// DISASM-NOT: OpFunctionParameter %_ptr_Function_int
//
// A mutable lambda's captures persist between its calls, and a copy of the lambda has its own
// ([expr.prim.lambda.closure]).
#include <metal_stdlib>
using namespace metal;
kernel void k(device int* out [[buffer(0)]], uint i [[thread_position_in_grid]])
{
	int n = int(i);
	auto next = [n]() mutable { return ++n; };
	out[0] = next();
	auto copy = next;
	out[1] = next();
	out[2] = next() + copy();
	out[3] = n;
}
