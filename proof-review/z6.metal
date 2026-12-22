// EXPECT valid (reflection names parse as JSON to "a<newline>b<tab>c?'" and the OpEntryPoint has the same bytes)
#include <metal_stdlib>
using namespace metal;
[[host_name("a\nb\tc\?\'")]] kernel void k(device int* d [[buffer(0)]]) { d[0] = 1; }
[[user_annotation("l1\nl2")]] kernel void m(device int* d [[buffer(0)]]) { d[0] = 1; }
