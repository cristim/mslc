// EXPECT: valid
// sizeof an array of textures is its elements' 8 bytes each, as of the same array in an argument buffer.
#include <metal_stdlib>
using namespace metal;
kernel void k(device uint* o [[buffer(0)]], array<texture2d<float>, 4> t, texture2d<float> u) {
    static_assert(sizeof(t) == 32 && sizeof(t[0]) == 8 && sizeof(u) == 8, "");
    o[0] = sizeof(t);
}
