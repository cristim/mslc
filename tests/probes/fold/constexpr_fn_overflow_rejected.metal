// C++17 [expr.const]: signed overflow is no constant expression.
// EXPECT: error in a call of "up": signed overflow
#include <metal_stdlib>
using namespace metal;

constexpr int up(int x) { return x + 1; }
constant int A = up(2147483647);
kernel void k(device int* o [[buffer(0)]]) { o[0] = 1; }
