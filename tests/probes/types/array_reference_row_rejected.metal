// EXPECT: error is a row of an array or an array member
// MSL 2.12.1.3, C++17: C++ binds a row; mslc does not yet.
#include <metal_stdlib>
using namespace metal;
static uint h(thread uint (&a)[3]) { return a[0]; }
kernel void k(device uint *o [[buffer(0)]]) { uint x[2][3] = { { 1, 2, 3 }, { 4, 5, 6 } }; o[0] = h(x[1]); }
