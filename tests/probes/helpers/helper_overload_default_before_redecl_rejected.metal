// EXPECT: error no matching function for call to "f"
// Overloads declared above a call do not gain defaults from a later redeclaration below the call.
#include <metal_stdlib>
using namespace metal;
float f(int a, int b) { return float(a + b); }
float f(float a, float b) { return a + b; }
float caller(float a) { return f(a); }
float f(float a, float b = 2.0f);
kernel void k(device float* r [[buffer(0)]], uint g [[thread_position_in_grid]]) { r[g] = caller(float(g)); }
