// EXPECT: error [[host_name]] is lowered only on a kernel, vertex or fragment function
// MSL 4.1 section 5.1.10. A visible function gets no MTLFunction here.
#include <metal_stdlib>
using namespace metal;
[[host_name("h"), visible]] int helper(int x) { return x; }
kernel void a(device int* d [[buffer(0)]]) { d[0] = helper(1); }
