// EXPECT: error is specialized, and no class template of that name is declared above it
// Refs #416
#include <metal_stdlib>
using namespace metal;
template <> struct Q<int> { int v; };
kernel void k(device float* out [[buffer(0)]]) { out[0] = 1.0f; }
