// EXPECT: error attribute "user_annotation" cannot appear more than once
// MSL 4.1 section 5.1.12. One function has one annotation.
#include <metal_stdlib>
using namespace metal;
[[user_annotation("x")]] [[user_annotation("y")]] kernel void a(device int* d [[buffer(0)]]) { d[0] = 1; }
