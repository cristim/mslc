// EXPECT: error cannot call the entry point "k"
// MSL 4.1 section 5.1: an entry point is not called, also when its name is overloaded.
#include <metal_stdlib>
using namespace metal;
[[host_name("k1")]] kernel void k(device uint* o [[buffer(0)]]) { o[0] = 1; }
[[host_name("k2")]] kernel void k(device float* o [[buffer(0)]]) { o[0] = 1.0f; }
kernel void caller(device float* o [[buffer(0)]]) { k(o); }
