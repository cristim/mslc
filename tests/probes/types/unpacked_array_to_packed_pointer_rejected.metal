// EXPECT: error a packed vector and an unpacked one are different types
// MSL 2.2, 2.2.3, C++17 [over.ics.scs]: packed and unpacked vectors are different types, of another size.
#include <metal_stdlib>
using namespace metal;
static uint f(thread packed_uint3 *a) { return a[1][0]; }
kernel void k(device uint *o [[buffer(0)]]) { uint3 w[2] = { uint3(1, 2, 3), uint3(4, 5, 6) }; o[0] = f(w); }
