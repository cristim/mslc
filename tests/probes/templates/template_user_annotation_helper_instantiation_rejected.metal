// EXPECT: error [[user_annotation]] is only supported on an explicit instantiation of an entry point
// MSL 4.1 section 5.1.12. A helper has no reflection entry.
#include <metal_stdlib>
using namespace metal;
template <typename T> T f(T x) { return x; }
template [[user_annotation("x")]] float f<float>(float);
kernel void k(device float* out [[buffer(0)]]) { out[0] = f(1.0f); }
