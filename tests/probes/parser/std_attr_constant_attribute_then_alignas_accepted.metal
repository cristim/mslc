// EXPECT: valid
// alignas and an attribute in either order.
#include <metal_stdlib>
using namespace metal;
[[maybe_unused]] alignas(16) constant float g = 1;
kernel void k(device uint *o [[buffer(0)]]) { o[0] = 1; }
