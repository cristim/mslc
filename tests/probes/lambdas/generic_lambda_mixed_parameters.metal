// EXPECT: valid
// DISASM-MATCH: OpFunctionCall %uint
// DISASM-MATCH: OpFunctionCall %float
//
// A generic lambda with an ordinary parameter beside an auto one and a capture by reference that it writes.
// clang++: 6, 6, 12.
#include <metal_stdlib>
using namespace metal;
kernel void k(device uint *o [[buffer(0)]]) {
	uint n = 5;
	auto f = [&](auto x, uint y) { n += y; return x * y; };
	o[0] = f(2u, 3u);
	o[1] = uint(f(1.5f, 4u));
	o[2] = n;
}
