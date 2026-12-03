// RUN: grid=1 local=1 cases=3
// An ignored excess element of a scalar's braces is type-checked and not run: int x{{in[1], i++}} leaves i alone in Apple.
#include <metal_stdlib>
using namespace metal;
kernel void k(device int* out [[buffer(0)]], constant int* in [[buffer(1)]]) { int i = in[0]; int x { { in[1], i++ } }; out[1] = x; out[2] = i; }
