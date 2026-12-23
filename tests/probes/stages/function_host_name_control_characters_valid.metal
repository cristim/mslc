// EXPECT: valid
// MSL 4.1 section 5.1.10: a newline and a tab in a name are escaped in the reflection JSON.
// REFLECT: "name": "a\u000ab\u0009c?'"
// REFLECT: "user_annotation": "l1\u000al2"
#include <metal_stdlib>
using namespace metal;
[[host_name("a\nb\tc\?\'")]] kernel void k(device int* d [[buffer(0)]]) { d[0] = 1; }
[[user_annotation("l1\nl2")]] kernel void m(device int* d [[buffer(0)]]) { d[0] = 1; }
