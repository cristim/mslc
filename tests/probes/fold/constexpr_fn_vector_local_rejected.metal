// Only scalars are evaluated; a vector in a constexpr body is refused where a constant is needed.
// EXPECT: error the local "v" is not a scalar
#include <metal_stdlib>
using namespace metal;

constexpr int f(int x) { int2 v = int2(x); return v.x; }
constant int t[f(2)] = { 1 };
kernel void k(device int* o [[buffer(0)]]) { o[0] = 1; }
