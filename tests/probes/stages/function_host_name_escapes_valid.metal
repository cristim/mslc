// EXPECT: valid
// MSL 4.1 section 5.1.10: the name is a string literal, so a quote and a backslash in it reach the module as
// themselves and are escaped in the reflection JSON.
// DISASM: "a\"b\\c d"
// REFLECT: "name": "a\"b\\c d"
#include <metal_stdlib>
using namespace metal;
[[host_name("a\"b\\c d")]] kernel void k(device int* d [[buffer(0)]]) { d[0] = 1; }
