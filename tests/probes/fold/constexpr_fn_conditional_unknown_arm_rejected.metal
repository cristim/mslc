// The type of a conditional needs both arms; with one that is not typed, the value is not taken unconverted.
// EXPECT: error the type of the arm not taken of a conditional is not known here
#include <metal_stdlib>
using namespace metal;

constexpr float f(bool c) { return (c ? 1 : sqrt(2.0f)) / 2; }
static_assert(f(true) == 0.5f, "half");
kernel void k(device int* o [[buffer(0)]]) { o[0] = 1; }
