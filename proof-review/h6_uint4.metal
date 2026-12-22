// EXPECT: error which is not valid for [[dispatch_threads_per_threadgroup]]
#include <metal_stdlib>
using namespace metal;
kernel void k(device uint* o [[buffer(0)]], uint4 d [[dispatch_threads_per_threadgroup]]) { o[0] = d.x; }
