// EXPECT: valid
// RUN: grid=256 local=64 seed=1 cases=1 elems=256
// Apple's float atan2(y, x) is atan(y / x) plus pi when x < 0 and y is not negative, minus pi when both
// are: a -0 in x flips the sign of the quarter turn (atan2(3, -0) is -pi/2), atan2(-0, -3) is +pi, and
// 0/0 and inf/inf are NaN. GLSL.std.450 Atan2 is C99's and undefined at x = y = 0. A half atan2 is C99's,
// including atan2(0, 0) = 0 and atan2(+-0, -0) = +-pi. All pairs of 16 values, through a runtime index.
// Without this lowering diffcheck reports the signed zeros and 0/0. The ULP bound is loosened for f: lavapipe's
// atan is a few 1e-6 off Apple's (known-issues), which this probe is not about.
// DIFFCHECK-ULP: f 1024
// DISASM-MATCH: OpExtInst %float %[0-9]+ Atan %
// DISASM-MATCH: OpExtInst %float %[0-9]+ Atan2 %
// DISASM-NOT: OpExtInst %half
#include <metal_stdlib>
using namespace metal;
constant float xs[16] = { -INFINITY, -3.0, -2.5, -2.0, -1.0, -0.5, -0.0, 0.0, 0.5, 1.0, 2.0, 2.5, 3.0, INFINITY, NAN, 100.0 };
kernel void k(device float* f [[buffer(0)]], device half* h [[buffer(1)]], uint i [[thread_position_in_grid]]) {
	f[i] = atan2(xs[i / 16], xs[i % 16]);
	h[i] = atan2(half(xs[i / 16]), half(xs[i % 16]));
}
