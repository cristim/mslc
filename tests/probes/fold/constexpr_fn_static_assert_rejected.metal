// A false static_assert on a call fails with its message.
// EXPECT: error static assertion failed: six
#include <metal_stdlib>
using namespace metal;

constexpr int twice(int x) { return 2 * x; }
static_assert(twice(2) == 6, "six");
kernel void k(device int* o [[buffer(0)]]) { o[0] = 1; }
