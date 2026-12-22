// EXPECT: error this use of rgba8unorm<half4> is not lowered
//
// MSL 2.7 allows only assignment and equality comparison of a pixel data type.
#include <metal_stdlib>
using namespace metal;
kernel void pixel_types_arithmetic(device rgba8unorm<half4> *p [[buffer(0)]], device half4 *o [[buffer(1)]]) {
    o[0] = p[0] * 0.5h;
}
