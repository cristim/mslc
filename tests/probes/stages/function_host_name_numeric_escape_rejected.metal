// EXPECT: error are lowered in [[host_name]]
// MSL 4.1 section 5.1.10. A NUL would cut the name short.
#include <metal_stdlib>
using namespace metal;
[[host_name("a\0b")]] kernel void a(device int* d [[buffer(0)]]) { d[0] = 1; }
