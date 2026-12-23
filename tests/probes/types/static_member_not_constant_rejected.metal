// EXPECT: error is not a constant
// Refs #532
#include <metal_stdlib>
using namespace metal;
struct S { static int k; };
kernel void k(device int* o [[buffer(0)]]) { o[0] = 0; }
