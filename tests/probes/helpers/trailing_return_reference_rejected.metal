// EXPECT: error has a reference as its trailing return type
#include <metal_stdlib>
using namespace metal;
auto f(thread float& x) -> thread float& { return x; }
kernel void k(device float* out [[buffer(0)]]) { out[0] = 1.0f; }
