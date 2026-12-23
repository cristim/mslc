// EXPECT: valid
// DISASM: RoundEven
// DISASM: NoContraction
//
// Apple: a pixel data type is built from one value of T or a scalar, or from none (zero bits), with
// parentheses or braces, also as a struct member; a store rounds the exact product.
#include <metal_stdlib>
using namespace metal;
struct S { rgba8unorm<half4> a; };
kernel void pixel_types_braces(device rgba8unorm<half4> *p [[buffer(0)]], device rgba8snorm<half4> *s [[buffer(1)]],
    device float4 *o [[buffer(2)]], uint i [[thread_position_in_grid]]) {
    p[0] = rgba8unorm<half4>(half4(o[0]));
    p[1] = rgba8unorm<half4>(0.5h);
    p[2] = rgba8unorm<half4>();
    rgba8unorm<half4> x = {half4(o[1])};
    rgba8unorm<half4> none = {};
    rgba8unorm<half4> copy{p[1]};
    S set = {half4(o[2])};
    S empty = {};
    S elided = {1u};
    rgba8unorm<half4> two[2] = {half4(1.0h), x};
    p[3] = x; p[4] = none; p[5] = copy; p[6] = set.a; p[7] = empty.a; p[8] = elided.a; p[9] = two[1];
    p[10] = 0.5h;
    p[11] = s[0];
}
