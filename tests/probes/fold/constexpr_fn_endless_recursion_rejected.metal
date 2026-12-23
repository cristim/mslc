// A recursion without end stops at the depth limit.
// EXPECT: error calls are active
#include <metal_stdlib>
using namespace metal;

constexpr int f(int x) { return f(x + 1); }
constant int A = f(0);
kernel void k(device int* o [[buffer(0)]]) { o[0] = 1; }
