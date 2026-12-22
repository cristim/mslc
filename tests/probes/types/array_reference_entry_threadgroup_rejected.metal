// EXPECT: error for an entry point's device and constant buffers only
// MSL 2.8: a threadgroup argument has no length before the pipeline.
#include <metal_stdlib>
using namespace metal;
kernel void k(device uint *o [[buffer(0)]], threadgroup uint (&a)[4] [[threadgroup(0)]]) { o[0] = a[1]; }
