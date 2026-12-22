// EXPECT valid (entry points "x" and "a": the host names differ, and "a" as a source name is not what a host sees)
#include <metal_stdlib>
using namespace metal;
[[host_name("x")]] kernel void a(device int* d [[buffer(0)]]) { d[0] = 1; }
template <typename T> kernel void t(device T* d [[buffer(0)]]) { d[0] = T(2); }
template [[host_name("a")]] kernel void t(device int*);
