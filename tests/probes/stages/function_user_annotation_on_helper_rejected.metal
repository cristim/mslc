// EXPECT: error [[user_annotation]] is lowered only on a kernel, vertex or fragment function
// MSL 4.1 section 5.1.12. A visible function has no reflection entry here.
#include <metal_stdlib>
using namespace metal;
[[visible, user_annotation("x")]] int helper(int x) { return x; }
kernel void a(device int* d [[buffer(0)]]) { d[0] = helper(1); }
