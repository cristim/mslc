// A local is in scope in its own initialiser, where it has no value: the outer "x" is not read.
// EXPECT: error "x" is read before it has a value
#include <metal_stdlib>
using namespace metal;

constexpr int f() { int x = 1; { int x = x + 1; return x; } }
kernel void k(device int* o [[buffer(0)]]) { int a[f()]; a[0] = 1; o[0] = a[0]; }
