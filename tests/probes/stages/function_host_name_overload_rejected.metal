// EXPECT: error overloading a kernel, vertex or fragment function is not lowered
// MSL 4.1 section 5.1.10. Two names do not make two source functions of one name lowered.
#include <metal_stdlib>
using namespace metal;
[[host_name("one")]] kernel void a(device int* d [[buffer(0)]]) { d[0] = 1; }
[[host_name("two")]] kernel void a(device float* d [[buffer(0)]]) { d[0] = 2.0f; }
