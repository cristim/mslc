// EXPECT: error cannot assign to a literal
// Apple: no matching function for call to 'sincos' (a literal is not a place).
#include <metal_stdlib>
using namespace metal;
kernel void k(device float* out [[buffer(0)]]) {
    out[0] = sincos(out[1], 1.0f);
}
