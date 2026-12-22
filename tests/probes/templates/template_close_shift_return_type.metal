// EXPECT: valid
// Refs #535. ">>" closes array<T, N> and the enable_if_t around it.
#include <metal_stdlib>
using namespace metal;
enable_if_t<true, array<int, 2>> f(int a) { array<int, 2> r; r[0] = a; r[1] = 2; return r; }
kernel void k(device int* o [[buffer(0)]]) { array<int, 2> r = f(o[1]); o[0] = r[0]; }
