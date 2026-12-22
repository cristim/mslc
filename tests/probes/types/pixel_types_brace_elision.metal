// EXPECT: error this use of rgba8unorm<half4> is not lowered
//
// A member of a braced list is not filled into the stored bits.
#include <metal_stdlib>
using namespace metal;
struct Foo { rgba8unorm<half4> a; };

kernel void pixel_types_brace_elision(device Foo *p [[buffer(0)]]) {
    Foo f = {1u}; p[0] = f;
}
