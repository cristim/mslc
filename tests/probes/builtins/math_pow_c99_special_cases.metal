// EXPECT: valid
// RUN: grid=256 local=64 seed=1 cases=1 elems=256
// pow(x, y) on every pair of 16 values: both zeros, both infinities, NaN, negative bases with whole and
// fractional exponents, 1 and -1 beside infinity and NaN. Apple's pow is C99's: pow(-2, 3) is -8,
// pow(0, 0) and pow(NaN, 0) are 1, pow(-0, -3) is -inf. GLSL.std.450 Pow leaves a negative x and x = 0
// with y <= 0 undefined, so mslc takes Pow of |x| and selects the rest. A half is computed in float, as
// Apple does. The tables are read by a runtime index so that no driver folds the call.
// Without the selects diffcheck reports NaN for pow(-2, 3) and 0 for pow(0, 0), among many lanes.
// DISASM-MATCH: OpExtInst %float %[0-9]+ Pow %[0-9]+ %
// DISASM: OpIsInf
// DISASM: OpFNegate
#include <metal_stdlib>
using namespace metal;
constant float xs[16] = { -INFINITY, -3.0, -2.5, -2.0, -1.0, -0.5, -0.0, 0.0, 0.5, 1.0, 2.0, 2.5, 3.0, INFINITY, NAN, 1e10 };
kernel void k(device float* f [[buffer(0)]], device half* h [[buffer(1)]], uint i [[thread_position_in_grid]]) {
	f[i] = pow(xs[i / 16], xs[i % 16]);
	h[i] = pow(half(xs[i / 16]), half(xs[i % 16]));
}
