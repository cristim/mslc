// RUN: grid=64 local=16 cases=1
// No compute thread is a helper: Apple's simd_is_helper_thread is false in a kernel.
#include <metal_stdlib>
using namespace metal;
kernel void k(device uint *o [[buffer(0)]], uint i [[thread_position_in_grid]]) { o[i] = simd_is_helper_thread() ? 7u + i : 3u + i; }
