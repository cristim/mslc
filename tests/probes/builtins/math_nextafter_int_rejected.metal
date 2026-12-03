// EXPECT: error nextafter takes float or half
#include <metal_stdlib>
using namespace metal;
kernel void k(device int* out [[buffer(0)]]) {
    out[0] = nextafter(out[1], out[2]);
}
