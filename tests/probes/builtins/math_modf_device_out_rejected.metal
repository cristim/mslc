// EXPECT: error out parameter is a thread reference
// Apple: no matching function for call to 'modf' (a device place does not bind to a thread reference).
#include <metal_stdlib>
using namespace metal;
kernel void k(device float* out [[buffer(0)]]) {
    out[0] = modf(out[1], out[2]);
}
