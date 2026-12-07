// EXPECT: valid
// RUN: grid=256 local=64 seed=1 cases=1 elems=256
// Apple's metal::precise::atan2 is C99's, unlike the plain float atan2 (math_atan2_apple_quadrants):
// precise::atan2(0.5, -0) is +pi/2, precise::atan2(-0, -3) is -pi, precise::atan2(0, 0) is 0 and
// precise::atan2(+-inf, inf) is +-pi/4. It keeps GLSL.std.450 Atan2, with the undefined (0, 0) selected.
// metal::fast::atan2 is the plain function's lowering. All pairs of 16 values, through a runtime index.
// DIFFCHECK-ULP: f 1024
// DISASM-MATCH: OpExtInst %float %[0-9]+ Atan2 %
#include <metal_stdlib>
using namespace metal;
constant float xs[16] = { -INFINITY, -3.0, -2.5, -2.0, -1.0, -0.5, -0.0, 0.0, 0.5, 1.0, 2.0, 2.5, 3.0, INFINITY, NAN, 100.0 };
kernel void k(device float* f [[buffer(0)]], uint i [[thread_position_in_grid]]) {
	f[i] = metal::precise::atan2(xs[i / 16], xs[i % 16]);
}
