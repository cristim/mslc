// EXPECT: error "typename" has to be followed by a qualified name
// Refs #416
#include <metal_stdlib>
using namespace metal;
template <typename T> typename float make(T v) { return v; }
kernel void k(device float* out [[buffer(0)]]) { out[0] = make(1.0f); }
