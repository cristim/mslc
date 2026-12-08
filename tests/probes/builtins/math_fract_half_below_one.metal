// EXPECT: valid
// RUN: grid=256 local=64 seed=1 cases=1 elems=256
// A half fract is below 1: x - floor(x) of -1e-5h rounds to 1 in half, and Apple answers the half
// below it, 0.99951171875. A float fract is x - floor(x), which is 1 for -1e-10 (Apple does the same).
// Without the clamp diffcheck reports 1 for -1e-5h. Infinity and NaN are left out: Apple's answer for
// them differs between fast and safe math (known-issues).
// DISASM-MATCH: OpFOrdGreaterThanEqual %bool %[0-9]+ %float_0_99951
#include <metal_stdlib>
using namespace metal;
constant float xs[16] = { -3.5, -1.0, -1e-4, -1e-5, -1e-10, -0.0, 0.0, 1e-10, 1e-5, 1e-4, 0.5, 1.0, 3.5, 1e4, -1e4, 65000.0 };
kernel void k(device float* f [[buffer(0)]], device half* h [[buffer(1)]], uint i [[thread_position_in_grid]]) {
	f[i] = fract(xs[i % 16]);
	h[i] = fract(half(xs[i % 16]));
}
