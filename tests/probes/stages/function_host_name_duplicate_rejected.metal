// EXPECT: error two entry points are named "same"
// MSL 4.1 section 5.1.10. Different functions cannot have one name.
#include <metal_stdlib>
using namespace metal;
[[host_name("same")]] kernel void a(device int* d [[buffer(0)]]) { d[0] = 1; }
[[host_name("same")]] kernel void b(device int* d [[buffer(0)]]) { d[0] = 2; }
