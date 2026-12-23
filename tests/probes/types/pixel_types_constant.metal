// EXPECT: error a constant metal::rgba8unorm<half4> is not lowered
//
// A constant would hold the bits its list names.
#include <metal_stdlib>
using namespace metal;
struct Foo { rgba8unorm<half4> a; };
constant rgba8unorm<half4> kColour = {1};
kernel void pixel_types_constant(device Foo *p [[buffer(0)]]) {
    p[0].a = kColour;
}
