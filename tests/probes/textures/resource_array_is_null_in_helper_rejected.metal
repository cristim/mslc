// EXPECT: error is_null_texture is lowered on a texture parameter of the entry point itself
#include <metal_stdlib>
using namespace metal;
bool f(array<texture2d<float>, 2> t) { return is_null_texture(t[0]); }
kernel void k(device float* o [[buffer(0)]], array<texture2d<float>, 2> t) {
    o[0] = f(t);
}
