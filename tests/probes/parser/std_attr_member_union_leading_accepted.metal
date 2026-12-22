// EXPECT: valid
// Ahead of an anonymous union.
#include <metal_stdlib>
using namespace metal;
struct A { [[maybe_unused]] union { uint a; int b; }; };
kernel void k(device uint *o [[buffer(0)]]) { o[0] = 1; }
