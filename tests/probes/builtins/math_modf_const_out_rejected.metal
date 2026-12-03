// EXPECT: error out parameter is not writable
// Apple: no matching function for call to 'modf' (a const place).
#include <metal_stdlib>
using namespace metal;
kernel void k(device float* out [[buffer(0)]]) {
    const float whole = 0.0f;
    out[0] = modf(out[1], whole);
}
