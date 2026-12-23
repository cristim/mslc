// EXPECT: valid
// After alignas behind the name.
#include <metal_stdlib>
using namespace metal;
kernel void k(device uint *o [[buffer(0)]]) { uint x alignas(16) [[maybe_unused]] = 1; o[0] = x; }
