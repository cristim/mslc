// EXPECT: error a packed vector and an unpacked one are different types
// MSL 2.2, 2.2.3, C++17 [over.ics.scs]: packed and unpacked vectors are different types, of another size.
#include <metal_stdlib>
using namespace metal;
static uint f(thread uint3 a[][2]) { return a[0][0].x; }
kernel void k(device uint *o [[buffer(0)]]) { packed_uint3 w[2][2] = {}; o[0] = f(w); }
