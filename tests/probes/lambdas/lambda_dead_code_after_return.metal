// EXPECT: valid
// DISASM-MATCH: OpFunctionCall %uint
//
// Code after a return is lowered a second time in a module that is dropped, which finds the closures the first
// run added under the same names.
#include <metal_stdlib>
using namespace metal;
template <typename T> T t(T x) { auto f = [=](T y) { return x * y; }; return f(x); }
uint h(uint x) {
	auto g = [=](auto y) { return y + x; };
	return t(x) + g(1u);
	return t(x + 1) + uint(g(1.5f)) + uint(t(2.0f));
}
kernel void k(device uint *o [[buffer(0)]]) { o[0] = h(3u); }
