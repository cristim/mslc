// EXPECT: valid
// DISASM-MATCH: OpFunctionCall %void
// DISASM-MATCH: OpFunctionCall %uint
//
// "thread const auto &" and "thread auto &" parameters, a mutable generic lambda, a capture by copy, a constant used
// without a capture, a lambda within the body and an immediate call. clang++: x is 9, y is 3.5, o is
// 9, 3, 13, 22.
#include <metal_stdlib>
using namespace metal;
kernel void k(device uint *o [[buffer(0)]]) {
	const uint two = 2;
	uint seven = 7;
	auto bump = [](thread auto &v, thread const auto &by) { v += by; };
	uint x = 5;
	float y = 1.5f;
	bump(x, 4u);
	bump(y, two);
	o[0] = x;
	o[1] = uint(y);
	auto count = [n = 0u, seven](auto step) mutable { n += uint(step); auto g = [&] { return n; }; return g() + seven; };
	count(2u);
	o[2] = count(4.0f);
	o[3] = [=](auto v) { return v * two + seven; }(7u) + 1u;
}
