// EXPECT: valid
// alignas and an attribute in either order.
#include <metal_stdlib>
using namespace metal;
struct A { [[maybe_unused]] alignas(16) float a; };
kernel void k(device uint *o [[buffer(0)]]) { o[0] = 1; }
