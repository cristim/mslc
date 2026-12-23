// EXPECT: error [[user_annotation]] cannot be empty
// MSL 4.1 section 5.1.12. Not measured against Apple, so refused.
#include <metal_stdlib>
using namespace metal;
[[user_annotation("")]] kernel void a(device int* d [[buffer(0)]]) { d[0] = 1; }
