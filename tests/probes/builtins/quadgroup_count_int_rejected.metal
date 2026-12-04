// EXPECT: error [[quadgroups_per_threadgroup]], which has to be a uint or ushort scalar
#include <metal_stdlib>
using namespace metal;
kernel void k(device uint* out [[buffer(0)]], int n [[quadgroups_per_threadgroup]]) { out[0] = uint(n); }
