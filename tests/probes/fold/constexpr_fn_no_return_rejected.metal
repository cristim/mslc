// Flowing off the end is no constant expression.
// EXPECT: error it ends without returning a value
#include <metal_stdlib>
using namespace metal;

constexpr int f(int x) { if (x > 0) return x; }
enum E { A = f(0) };
kernel void k(device int* o [[buffer(0)]]) { o[0] = 1; }
