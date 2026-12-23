// EXPECT: valid
// alignas and an attribute in either order.
#include <metal_stdlib>
using namespace metal;
alignas(16) [[maybe_unused]] constant float g = 1;
kernel void k(device uint *o [[buffer(0)]]) { o[0] = 1; }
