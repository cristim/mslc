// EXPECT: valid
// DISASM-MATCH: OpFunctionCall %uint
// DISASM-MATCH: OpFunctionCall %float
//
// A generic lambda in a function template, its captures and body typed by both. clang++: run(3u) is 9,
// uint(run(1.25f)) is 3.
#include <metal_stdlib>
using namespace metal;
template <typename T> T run(T x) {
	auto add = [=](auto y) { return x + T(y); };
	return add(x) + add(1.0f) - T(1);
}
kernel void k(device uint *o [[buffer(0)]]) { o[0] = run(3u) ; o[1] = uint(run(1.25f)); }
