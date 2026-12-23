// EXPECT: error [[host_name]] cannot be empty
// MSL 4.1 section 5.1.10. An empty literal names nothing.
#include <metal_stdlib>
using namespace metal;
[[host_name("")]] kernel void a(device int* d [[buffer(0)]]) { d[0] = 1; }
