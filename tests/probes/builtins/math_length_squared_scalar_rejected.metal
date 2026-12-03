// EXPECT: error takes vectors, and Metal has no scalar length_squared
// Apple: call to 'length_squared' is ambiguous.
#include <metal_stdlib>
using namespace metal;
kernel void k(device float* out [[buffer(0)]]) {
    out[0] = length_squared(out[1]);
}
