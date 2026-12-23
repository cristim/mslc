// EXPECT: valid
// C++17 [dcl.attr.unused]: allowed on a variable, and changes nothing.
#include <metal_stdlib>
using namespace metal;

[[maybe_unused]] constant int kVal = 1;
kernel void k(device int* out [[buffer(0)]]) { out[0] = kVal; }
