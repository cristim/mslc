// EXPECT: error passes 1 arguments, and it takes 2
// A call inside a default argument expression resolves at that default's declaration, not at the caller.
#include <metal_stdlib>
using namespace metal;
float f(float a, float b);
float g(float x = f(1.5f)) { return x; }
float f(float a, float b = 2.0f) { return a + b; }
kernel void k(device float* r [[buffer(0)]], uint idx [[thread_position_in_grid]]) {
	r[idx] = g();
}
