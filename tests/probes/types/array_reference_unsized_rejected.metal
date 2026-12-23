// EXPECT: error of unknown length
// MSL 2.12.1.3, C++17: the length is part of the type.
#include <metal_stdlib>
using namespace metal;
kernel void k(device uint *o [[buffer(0)]], constant uint (&a [[buffer(1)]])[]) { o[0] = a[1]; }
