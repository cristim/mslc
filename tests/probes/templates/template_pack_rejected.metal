// EXPECT: error a parameter pack of a class template is not lowered
#include <metal_stdlib>
using namespace metal;
template <typename... Ts> struct Box {};
kernel void k(device float* out [[buffer(0)]]) { out[0] = 1.0f; }
