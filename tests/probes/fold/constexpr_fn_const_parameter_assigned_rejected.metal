// EXPECT: error "x" is assigned, which is const
// C++17 [dcl.type.cv]/4: a const parameter is not assigned, also in a constant evaluation.
#include <metal_stdlib>
using namespace metal;
constexpr int f(const int x) { x = 2; return x; }
kernel void k(device int* o [[buffer(0)]]) { constexpr int a = f(0); o[0] = a; }
