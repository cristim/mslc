// EXPECT: error transpose takes a float or half matrix
#include <metal_stdlib>
using namespace metal;
kernel void k(device float* out [[buffer(0)]]) {
    out[0] = transpose(out[1]);
}
