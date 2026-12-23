// A loop without end stops at the step limit.
// EXPECT: error constant evaluation takes too many steps
#include <metal_stdlib>
using namespace metal;

constexpr int f(int x) { while (x > 0) { } return x; }
constant int A = f(1);
kernel void k(device int* o [[buffer(0)]]) { o[0] = 1; }
