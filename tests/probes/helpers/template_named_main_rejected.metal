// EXPECT: error a function that is not an entry point cannot be called "main"
// MSL 1.5.4; C++17 [basic.start.main]: main is no template either.
#include <metal_stdlib>
using namespace metal;
template <typename T> T main(T x) { return x; }
kernel void k(device float *o [[buffer(0)]]) { o[0] = 1; }
