// EXPECT: error is in coherent memory
// Apple refuses a coherent place bound to a "device T&" parameter that is not coherent-qualified.
#include <metal_stdlib>
using namespace metal;
void set(device uint& r) {
    r = 1u;
}
kernel void k(coherent device uint* out [[buffer(0)]]) {
    set(out[0]);
}
