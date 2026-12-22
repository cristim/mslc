// EXPECT: error a lambda in a function template is not lowered yet
#include <metal_stdlib>
using namespace metal;
template <typename T> T twice(T x) { return [](T y) { return y * 2; }(x); }
kernel void k(device float* out [[buffer(0)]]) { out[0] = twice(1.0f); }
