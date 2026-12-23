// EXPECT: valid
// DISASM: OpConstant %uint 111
// DISASM-NOT: OpConstant %uint 222
//
// A class template instance first named in a body is read in the middle of it, and leaves the order of the lambdas
// after it: g(uint), declared below the kernel, stays out of sight ([basic.scope.pdecl]).
#include <metal_stdlib>
using namespace metal;
uint g(float) { return 111u; }
template <typename T> struct Box { T v; T get() const { return v; } };
kernel void k(device uint *o [[buffer(0)]]) {
	Box<uint> b = { 3 };
	auto f = [](uint x) { return g(x); };
	auto h = [](auto x) { return g(x); };
	o[0] = f(1u) + h(1u) + b.get();
}
uint g(uint) { return 222u; }
