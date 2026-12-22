// EXPECT: valid
// A standard attribute before a structured binding (#537, #547).
// DISASM-MATCH: %float_7
#include <metal_stdlib>
using namespace metal;
struct P { float a; float b; };
kernel void k(device float* o [[buffer(0)]]) {
	P p = { 7.0f, 8.0f };
	[[maybe_unused]] auto [a, b] = p;
	o[0] = a;
}
