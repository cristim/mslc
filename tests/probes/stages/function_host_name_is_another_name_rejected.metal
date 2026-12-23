// EXPECT: error two entry points are named "b"
// MSL 4.1 section 5.1.10. A host name cannot be another function's own name.
#include <metal_stdlib>
using namespace metal;
[[host_name("b")]] kernel void a(device int* d [[buffer(0)]]) { d[0] = 1; }
kernel void b(device int* d [[buffer(0)]]) { d[0] = 2; }
