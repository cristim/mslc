// A declaration that a case jumps over is in scope and has no value; an outer "y" is not written in its place.
// EXPECT: error a declaration in a switch outside a block of its own is not evaluated
#include <metal_stdlib>
using namespace metal;

constexpr int f(int s) { int y = 7; switch (s) { case 0: int y; break; case 1: y = 3; break; } return y; }
kernel void k(device int* o [[buffer(0)]]) { int a[f(1)]; a[0] = 1; o[0] = a[0]; }
