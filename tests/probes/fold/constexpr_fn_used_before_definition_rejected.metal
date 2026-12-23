// A function declared and not yet defined is not usable.
// EXPECT: error it is declared and not yet defined
#include <metal_stdlib>
using namespace metal;

constexpr int f(int x);
static_assert(f(1) == 1, "");
constexpr int f(int x) { return x; }
kernel void k(device int* o [[buffer(0)]]) { o[0] = 1; }
