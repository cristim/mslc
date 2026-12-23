// EXPECT: error duplicate member
// Refs #532
#include <metal_stdlib>
using namespace metal;
struct S { static constexpr constant int k = 1; int k; };
kernel void k(device int* o [[buffer(0)]]) { o[0] = 0; }
