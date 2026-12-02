// EXPECT: error out parameter has to be a variable
// Apple: no matching function for call to 'modf' (a component does not bind to a reference).
#include <metal_stdlib>
using namespace metal;
kernel void k(device float* out [[buffer(0)]]) {
    float3 whole;
    out[0] = modf(out[1], whole.x);
}
