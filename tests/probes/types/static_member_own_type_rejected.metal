// EXPECT: error the type of the struct it is in
// Refs #532
#include <metal_stdlib>
using namespace metal;
struct S { int x; static constant S zero = { 0 }; };
kernel void k(device int* o [[buffer(0)]]) { o[0] = 0; }
