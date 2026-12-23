// EXPECT: valid
// DISASM-MATCH: OpFunctionCall %void
// DISASM-MATCH: OpFAdd %float
//
// In a function template: a capture by reference that writes, a copy, and a lambda in a lambda that captures
// through it (C++17 [expr.prim.lambda.capture]). clang++: run(3u) is 17, uint(run(2.0f)) is 12.
#include <metal_stdlib>
using namespace metal;
template <typename T> T run(T x) {
	T sum = T(0);
	auto add = [&](T y) { sum += y; };
	add(x);
	add(x);
	auto outer = [=] { auto inner = [&] { return sum + x; }; return inner() + x * T(2); };
	return outer() + T(2);
}
kernel void k(device uint *o [[buffer(0)]]) { o[0] = run(3u); o[1] = uint(run(2.0f)); }
