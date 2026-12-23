// EXPECT: valid
// MSL 4.1 section 5.1.10: two, three and four byte UTF-8 sequences are kept as they are.
// REFLECT: "name": "é€😀"
#include <metal_stdlib>
using namespace metal;
[[host_name("é€😀")]] kernel void k(device int* d [[buffer(0)]]) { d[0] = 1; }
