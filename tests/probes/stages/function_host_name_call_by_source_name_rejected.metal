// EXPECT: error cannot call the entry point "a"
// MSL 4.1 section 5.1.10. The source name still names the function in the source.
#include <metal_stdlib>
using namespace metal;
[[host_name("renamed")]] kernel void a(device int* d [[buffer(0)]]) { d[0] = 1; }
void helper(device int* d) { a(d); }
kernel void b(device int* d [[buffer(0)]]) { helper(d); }
