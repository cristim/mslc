// EXPECT: error a packed vector and an unpacked one are different types
// MSL 2.2.3, C++17 [conv.ptr]: a pointer to a packed vector does not convert to one to the unpacked vector.
#include <metal_stdlib>
using namespace metal;
static uint f(constant uint3 *a) { return a[1][0]; }
static uint g(constant packed_uint3 *a) { return f(a); }
kernel void k(device uint *o [[buffer(0)]], constant packed_uint3 *w [[buffer(1)]]) { o[0] = g(w); }
