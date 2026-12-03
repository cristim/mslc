// EXPECT: error "typename" has to be followed by a qualified name
// Refs #416: Apple: expected a qualified name after 'typename'.
#include <metal_stdlib>
using namespace metal;
template <typename T> T f(T v) { typename T x = v; return x; }
kernel void k(device float* out [[buffer(0)]]) { out[0] = f(1.0f); }
