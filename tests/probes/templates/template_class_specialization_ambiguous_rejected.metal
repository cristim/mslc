// EXPECT: error match equally
// Refs #416
#include <metal_stdlib>
using namespace metal;
template <typename T, int N> struct P { static T f(T v) { return v; } };
template <typename T> struct P<T, 4> { static T f(T v) { return v; } };
template <int N> struct P<float, N> { static float f(float v) { return v; } };
kernel void k(device float* out [[buffer(0)]]) { out[0] = P<float, 4>::f(1.0f); }
