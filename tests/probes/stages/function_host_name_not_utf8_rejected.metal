// EXPECT: error [[host_name]] needs a string of UTF-8 with no NUL character
// MSL 4.1 section 5.1.10: byte 0xff can be held by neither an OpEntryPoint nor the reflection JSON.
#include <metal_stdlib>
using namespace metal;
[[host_name("aÿb")]] kernel void k(device int* d [[buffer(0)]]) { d[0] = 1; }
