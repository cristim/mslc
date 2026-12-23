// EXPECT: valid
// DISASM-MATCH: OpUDiv %uint
// DISASM-MATCH: OpFDiv %float
//
// decltype of an auto parameter is that instance's type, so the division is of it. clang++: f(3u) is 1,
// uint(f(3.0f) * 10.0f) is 15.
#include <metal_stdlib>
using namespace metal;
kernel void k(device uint *o [[buffer(0)]]) {
	auto f = [](auto x) { decltype(x) y = x; return y / 2; };
	o[0] = f(3u);
	o[1] = uint(f(3.0f) * 10.0f);
}
