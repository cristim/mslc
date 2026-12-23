// EXPECT: valid
// C++17 [dcl.attr.unused]: ahead of a member typedef.
#include <metal_stdlib>
using namespace metal;
struct A { [[maybe_unused]] typedef uint T; T a; };
kernel void k(device uint *o [[buffer(0)]]) { o[0] = 1; }
