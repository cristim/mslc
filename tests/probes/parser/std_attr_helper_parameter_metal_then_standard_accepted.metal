// EXPECT: valid
// A standard list after a Metal one.
#include <metal_stdlib>
using namespace metal;
float4 h(float4 p [[position]] [[maybe_unused]]) { return p; }
kernel void k(device uint *o [[buffer(0)]]) { o[0] = 1; }
