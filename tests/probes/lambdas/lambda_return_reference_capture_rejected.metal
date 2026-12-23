// EXPECT: error returns a lambda that captures by reference
#include <metal_stdlib>
using namespace metal;
auto make() { float a = 1.0f; return [&] { return a; }; }
kernel void k(device float* out [[buffer(0)]]) { out[0] = make()(); }
