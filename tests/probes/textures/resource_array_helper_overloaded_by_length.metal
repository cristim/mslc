// EXPECT: valid
// Overloads that differ in the array's length, or take one texture, are different functions.
#include <metal_stdlib>
using namespace metal;
float f(array<texture2d<float>, 2> t) { return t[1].read(uint2(0)).x; }
float f(array<texture2d<float>, 3> t) { return t[2].read(uint2(0)).x; }
float f(texture2d<float> t) { return t.read(uint2(0)).x; }
kernel void k(device float* o [[buffer(0)]], array<texture2d<float>, 2> a, array<texture2d<float>, 3> b) {
    o[0] = f(a) + f(b) + f(a[0]);
}
