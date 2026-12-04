// EXPECT: error passes 1 arguments, and it takes 2
// A call written above the redeclaration that adds a default does not see that default (Apple refuses).
#include <metal_stdlib>
using namespace metal;
float u(float a, float b);
float caller(float a) { return u(a); }
float u(float a, float b = 2.0f) { return a + b; }
kernel void k(device float* r [[buffer(0)]], uint g [[thread_position_in_grid]]) { r[g] = caller(float(g)); }
