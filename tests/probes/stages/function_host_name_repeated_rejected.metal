// EXPECT: error attribute "host_name" cannot appear more than once
// MSL 4.1 section 5.1.10. One function has one name.
#include <metal_stdlib>
using namespace metal;
[[host_name("one")]] [[host_name("two")]] kernel void a(device int* d [[buffer(0)]]) { d[0] = 1; }
