// EXPECT: error 'double' is not supported in Metal
#include <metal_stdlib>
using namespace metal;
kernel void numeric_limits_double_rejected(device float* out [[buffer(0)]]) { out[0] = float(numeric_limits<double>::epsilon()); }
