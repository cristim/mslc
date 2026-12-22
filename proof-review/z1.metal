// EXPECT valid (swapped names: entry points "a" and "b"; "a" stores 2)
#include <metal_stdlib>
using namespace metal;
[[host_name("b")]] kernel void a(device int* d [[buffer(0)]]) { d[0] = 1; }
[[host_name("a")]] kernel void b(device int* d [[buffer(0)]]) { d[0] = 2; }
