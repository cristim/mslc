// EXPECT valid with -V: n is indexed with in ordinary code before the clamp in a computed constant uses it (OpSelect %uint of an %int operand).
#include <metal_stdlib>
using namespace metal;
constant int n [[function_constant(0)]];
constant float tab[2] = { 1.0f, 4.0f };
constant float x = tab[n];
kernel void k(device float* out [[buffer(0)]]) { out[n] = 1.0f; out[3] = x; }
