// EXPECT: error "y" is assigned, which is const
// C++17 [dcl.type.cv]/4: a const object is not modified, also in a constant evaluation.
#include <metal_stdlib>
using namespace metal;
constexpr int f(int x) { const int y = x; y++; return y; }
kernel void k(device int* o [[buffer(0)]]) { constexpr int a = f(0); o[0] = a; }
