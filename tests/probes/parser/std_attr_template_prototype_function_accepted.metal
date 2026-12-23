// EXPECT: valid
// A standard attribute on one declaration makes no second template.
#include <metal_stdlib>
using namespace metal;
template <typename T> [[maybe_unused]] T f(T x);
template <typename T> T f(T x) { return x; }
kernel void k(device uint *o [[buffer(0)]]) { o[0] = f(o[1]); }
