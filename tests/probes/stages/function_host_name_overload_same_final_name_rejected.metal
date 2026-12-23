// EXPECT: error two entry points are named "k"
// MSL 4.1 section 5.1.10. One overload's host_name is the source name another one keeps.
#include <metal_stdlib>
using namespace metal;
kernel void k(device uint* o [[buffer(0)]]) { o[0] = 1; }
[[host_name("k")]] kernel void k(device float* o [[buffer(0)]]) { o[0] = 1.0f; }
