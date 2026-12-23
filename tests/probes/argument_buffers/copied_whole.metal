// EXPECT: error used as a value
#include <metal_stdlib>
using namespace metal;
struct R { texture2d<float> a; device float* p; };
kernel void k(constant R& r [[buffer(0)]]) { R copy = r; copy.p[0] = 1.0; }
