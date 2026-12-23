// EXPECT: valid
// The same on a parameter.
#include <metal_stdlib>
using namespace metal;
template <typename T> T f(T x);
template <typename T> T f([[maybe_unused]] T x) { return x; }
kernel void k(device uint *o [[buffer(0)]]) { o[0] = f(o[1]); }
