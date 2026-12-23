// EXPECT: valid
// After the name of an entry point.
#include <metal_stdlib>
using namespace metal;
kernel void k [[maybe_unused]] (device uint *o [[buffer(0)]]) { o[0] = 1; }
