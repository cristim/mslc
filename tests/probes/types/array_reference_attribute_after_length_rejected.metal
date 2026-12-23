// EXPECT: error write it after the name, "T (&a [[buffer(n)]])[N]"
// Apple: "'buffer' attribute cannot be applied to types" where the attribute follows the length.
#include <metal_stdlib>
using namespace metal;
kernel void k(device uint *o [[buffer(0)]], constant uint (&a)[4] [[buffer(1)]]) { o[0] = a[2]; }
