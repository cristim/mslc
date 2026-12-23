// EXPECT: error needs an initialiser
// The attribute after alignas does not make it a function constant.
#include <metal_stdlib>
using namespace metal;
constant uint c alignas(16) [[maybe_unused]];
kernel void k(device uint *o [[buffer(0)]]) { o[0] = c; }
