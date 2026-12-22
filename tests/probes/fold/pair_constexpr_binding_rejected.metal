// EXPECT: error a structured binding is not evaluated
// A constant evaluation does not read a structured binding (#533, #537).
#include <metal_stdlib>
using namespace metal;
struct P { int a; int b; };
constexpr int f() { auto [a, b] = P { 2, 3 }; return a * 10 + b; }
kernel void k(device int* o [[buffer(0)]]) { static_assert(f() == 23, "value"); o[0] = 1; }
