// A shift past the width is no constant expression.
// EXPECT: error in a call of "up": a shift of a constant is by a count outside 0 to 31
#include <metal_stdlib>
using namespace metal;

constexpr int up(int n) { return 1 << n; }
constant int t[up(32)] = { 1 };
kernel void k(device int* o [[buffer(0)]]) { o[0] = 1; }
