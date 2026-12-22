// A call of a function that is not constexpr is no constant expression.
// EXPECT: error in a call of "inner": it is not constexpr
#include <metal_stdlib>
using namespace metal;

int inner(int x) { return x; }
constexpr int outer(int x) { return inner(x); }
constant int t[outer(2)] = { 1 };
kernel void k(device int* o [[buffer(0)]]) { o[0] = 1; }
