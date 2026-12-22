// Division by zero is no constant expression.
// EXPECT: error in a call of "div": an integer constant divides by zero
#include <metal_stdlib>
using namespace metal;

constexpr int div(int x, int y) { int r = x; r /= y; return r; }
static_assert(div(1, 0) == 0, "");
kernel void k(device int* o [[buffer(0)]]) { o[0] = 1; }
