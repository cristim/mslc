// EXPECT: error [[host_name]] needs a string literal argument
// MSL 4.1 section 5.1.10. The argument is a string literal.
#include <metal_stdlib>
using namespace metal;
[[host_name(abc)]] kernel void a(device int* d [[buffer(0)]]) { d[0] = 1; }
