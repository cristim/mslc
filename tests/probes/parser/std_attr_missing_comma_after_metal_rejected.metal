// EXPECT: error expected , or ] ahead of the attribute [[maybe_unused]]
// C++17 [dcl.attr.grammar].
#include <metal_stdlib>
using namespace metal;
struct O { float4 p [[position maybe_unused]]; };
kernel void k(device uint *o [[buffer(0)]]) { o[0] = 1; }
