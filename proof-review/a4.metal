// EXPECT: valid; j++ is evaluated exactly once per use (o[1] == 3)
#include <metal_stdlib>
using namespace metal;
float rd(texture2d<float> x) { return x.read(uint2(0)).x; }
template <typename T> T rt(texture2d<T> x) { return x.read(uint2(0)).x; }
kernel void k(device float* o [[buffer(0)]], array<texture2d<float>, 4> t) {
    int j = 0;
    float a = rd(t[j++]); a += rt(t[j++]); a += t[j++].read(uint2(0)).x;
    o[0] = a; o[1] = j;
}
