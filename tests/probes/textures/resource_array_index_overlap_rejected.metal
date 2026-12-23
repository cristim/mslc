// EXPECT: error the texture index 3 is used by more than one parameter
// MSL 5.2.1: the array at texture(0) takes the indices 0 to 3.
#include <metal_stdlib>
using namespace metal;
kernel void k(array<texture2d<float>, 4> t [[texture(0)]], texture2d<float> b [[texture(3)]],
              device float* o [[buffer(0)]]) {
    o[0] = t[0].read(uint2(0)).x + b.read(uint2(0)).x;
}
