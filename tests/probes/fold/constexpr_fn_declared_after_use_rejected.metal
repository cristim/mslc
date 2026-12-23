// A function declared after its use is not found.
// EXPECT: error no function "f" declared before this
#include <metal_stdlib>
using namespace metal;

constexpr long f(float x, float y) { return 1; }
constant int A = f(1);
constexpr int f(int x) { return x; }
kernel void k(device int* o [[buffer(0)]]) { o[0] = 1; }
