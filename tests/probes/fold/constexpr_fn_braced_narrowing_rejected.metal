// A braced initialiser does not narrow.
// EXPECT: error cannot be narrowed
#include <metal_stdlib>
using namespace metal;

constexpr int f() { int x{2.5f}; return x; }
kernel void k(device int* o [[buffer(0)]]) { int a[f()]; a[0] = 1; o[0] = a[0]; }
