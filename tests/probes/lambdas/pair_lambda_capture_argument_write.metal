// EXPECT: valid
// An argument writes a variable the lambda captures by reference; the call reads it after (#538, #550).
// DISASM-CAPTURE: OpStore (%[0-9]+) %int_1[_0-9]*[^_0-9a-zA-Z]
// DISASM-MATCH-CAPTURED: OpFunctionCall %int %[0-9]+ %[0-9]+ $1 %[0-9]+
#include <metal_stdlib>
using namespace metal;
kernel void k(device int* o [[buffer(0)]]) {
	int n = 1;
	auto f = [&](int add) { return n * 10 + add; };
	o[0] = f(n++);
}
