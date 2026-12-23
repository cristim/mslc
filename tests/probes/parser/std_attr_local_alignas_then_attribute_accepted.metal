// EXPECT: valid
// alignas and an attribute in either order.
#include <metal_stdlib>
using namespace metal;
kernel void k(device uint *o [[buffer(0)]]) { alignas(16) [[maybe_unused]] uint x = 1; o[0] = x; }
