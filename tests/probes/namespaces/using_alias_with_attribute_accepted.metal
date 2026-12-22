// EXPECT: valid
// C++17 [dcl.attr.unused]: allowed on a type alias, and changes nothing.
#include <metal_stdlib>
using namespace metal;
struct S { float a; };
using T [[maybe_unused]] = S;
kernel void using_alias_with_attribute_accepted(device float *o [[buffer(0)]]) { o[0] = 1; }
