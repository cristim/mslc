// EXPECT: error outside its class
// Refs #532
#include <metal_stdlib>
using namespace metal;
struct S { static constexpr constant int k = 1; };
constant int S::k = 2;
kernel void k(device int* o [[buffer(0)]]) { o[0] = 0; }
