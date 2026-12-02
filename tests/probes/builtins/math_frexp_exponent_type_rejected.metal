// EXPECT: error out parameter has to be the same type
// Apple: no matching function for call to 'frexp' (an int exponent for a float3).
#include <metal_stdlib>
using namespace metal;
kernel void k(device float3* out [[buffer(0)]]) {
    int e;
    out[0] = frexp(out[1], e);
}
