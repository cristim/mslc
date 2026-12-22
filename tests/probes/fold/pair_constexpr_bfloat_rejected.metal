// EXPECT: error a bfloat value is not evaluated
// A constant evaluation does not take bfloat arithmetic (#521, #533).
#include <metal_stdlib>
using namespace metal;
constexpr int f() { return int(1.5bf + 1.0f); }
kernel void k(device int* o [[buffer(0)]]) { static_assert(f() == 2, "value"); o[0] = 1; }
