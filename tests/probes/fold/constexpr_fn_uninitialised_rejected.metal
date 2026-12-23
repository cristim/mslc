// Reading a local without a value is no constant expression.
// EXPECT: error "r" is read before it has a value
#include <metal_stdlib>
using namespace metal;

constexpr int f(bool set) { int r; if (set) r = 1; return r; }
constant int A = f(false);
kernel void k(device int* o [[buffer(0)]]) { o[0] = 1; }
