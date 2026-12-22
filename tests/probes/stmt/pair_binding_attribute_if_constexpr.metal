// EXPECT: valid
// A structured binding under attributes in the taken branch of if constexpr, and in the discarded one (#537, #547).
// DISASM-MATCH: %float_8
#include <metal_stdlib>
using namespace metal;
struct P { float a; float b; };
template <typename T> float f(P p) {
	if constexpr (sizeof(T) == 4) [[likely]] {
		[[maybe_unused]] auto [a, b] = p;
		return b;
	} else {
		[[maybe_unused]] auto [a, b, c] = p;
		return c;
	}
}
kernel void k(device float* o [[buffer(0)]]) {
	P p = { 7.0f, 8.0f };
	o[0] = f<int>(p);
}
