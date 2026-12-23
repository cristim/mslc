// EXPECT: error so a pointer parameter has to name the
// MSL 2.2, 2.2.3, C++17 [over.ics.scs]: packed and unpacked vectors are different types, of another size.
#include <metal_stdlib>
using namespace metal;
template <typename U> static uint f(thread uint3 *a, U u) { return a[1][0]; }
template <typename U> static uint f(thread uint3 *a, U u, uint v = 0) { return a[0][0]; }
kernel void k(device uint *o [[buffer(0)]]) { packed_uint3 w[2] = { packed_uint3(1, 2, 3), packed_uint3(4, 5, 6) }; o[0] = f(w, 1); }
