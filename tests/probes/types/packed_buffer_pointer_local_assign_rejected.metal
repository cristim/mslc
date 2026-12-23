// EXPECT: error a packed vector and an unpacked one are different types
// MSL 2.2.3, C++17 [conv.ptr]: a pointer to a packed vector does not convert to one to the unpacked vector.
#include <metal_stdlib>
using namespace metal;
static uint g(device packed_uint3 *a, device uint3 *b) { device packed_uint3 *q = a; device uint3 *p = b; p = q; return p[1][0]; }
kernel void k(device uint *o [[buffer(0)]], device packed_uint3 *w [[buffer(1)]], device uint3 *u [[buffer(2)]]) { o[0] = g(w, u); }
