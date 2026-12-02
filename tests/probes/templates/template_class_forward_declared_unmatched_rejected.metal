// EXPECT: error is declared and not defined, and no specialization matches
// Refs #416: a use with no matching specialization and no primary body is an error, not the primary.
#include <metal_stdlib>
using namespace metal;
template <typename T, int N> struct P;
template <typename T> struct P<T, 4> { static T f(T v) { return v; } };
kernel void k(device float* out [[buffer(0)]]) { out[0] = P<float, 3>::f(1.0f); }
