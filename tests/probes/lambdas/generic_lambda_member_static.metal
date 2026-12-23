// EXPECT: valid
// DISASM-MATCH: OpFunctionCall %uint
//
// A generic lambda in a member function of a struct calls a static member of it. clang++: 15.
#include <metal_stdlib>
using namespace metal;
struct S {
	uint a;
	static uint h(uint x) { return x * 3; }
	uint f(uint x) const { auto g = [](auto y) { uint a = S::h(y); return a; }; return g(x); }
};
kernel void k(device uint *o [[buffer(0)]]) { S s = { 2 }; o[0] = s.f(5); }
