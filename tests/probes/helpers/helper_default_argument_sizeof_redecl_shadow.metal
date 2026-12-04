// EXPECT: valid
// Unevaluated sizeof in a default uses the declaring signature's parameters (including itself) over globals.
#include <metal_stdlib>
using namespace metal;
constant half a = 1.0h;
float f(float4 a, int n = sizeof(a + a));
float f(float4 b, int n) { return b.x + float(n); }
float g(float4 a = float4(sizeof(a + a))) { return a.x; }
kernel void k(device float* r [[buffer(0)]], uint idx [[thread_position_in_grid]]) {
	r[idx] = f(float4(float(idx))) + g();
}
