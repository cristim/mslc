// EXPECT: valid
// RUN: grid=256 local=64 seed=1 cases=1 elems=256
// powr(x, y) is +inf for x = +-0 and y < 0, NaN for 0^0 and for 0^NaN, and NaN for x < 0 on Apple. GLSL.std.450
// Pow is undefined for x = 0 with y <= 0 and for x < 0, so these are selected, on every pair of 16 values.
// Without the selects diffcheck reports 0 where Apple has +inf or NaN.
// DISASM-MATCH: OpExtInst %float %[0-9]+ Pow %[0-9]+ %
// DISASM: OpFOrdLessThan
#include <metal_stdlib>
using namespace metal;
constant float xs[16] = { -INFINITY, -3.0, -2.5, -2.0, -1.0, -0.5, -0.0, 0.0, 0.5, 1.0, 2.0, 2.5, 3.0, INFINITY, NAN, 1e10 };
kernel void k(device float* f [[buffer(0)]], uint i [[thread_position_in_grid]]) {
	f[i] = powr(xs[i / 16], xs[i % 16]);
}
