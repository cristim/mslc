// EXPECT error (byte 0xff is not UTF-8: neither the reflection JSON nor an OpEntryPoint literal can hold it)
#include <metal_stdlib>
using namespace metal;
[[host_name("aÿb")]] kernel void k(device int* d [[buffer(0)]]) { d[0] = 1; }
