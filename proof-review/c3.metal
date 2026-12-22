// EXPECT valid with -V: && in a derived vector component, transitively, in a loop condition.
#include <metal_stdlib>
using namespace metal;
constant int2 n [[function_constant(0)]];
constant bool2 g = bool2(n.x > 0 && n.y > 0, n.x > 1 || n.y > 1);
constant float f = g.x ? 4.0f : 2.0f;
constant float f2 = f + 1.0f;
kernel void k(device float* out [[buffer(0)]]) {
	for (int i = 0; float(i) < f2; ++i) { out[i] = f; }
}
