// EXPECT: valid with --mask-grid-size; a (no barrier) has grid_size_spec_ids and OpSelect, b (barrier) has neither
#include <metal_stdlib>
using namespace metal;
kernel void b(device uint* o [[buffer(0)]], uint n [[threads_per_grid]]) { threadgroup_barrier(mem_flags::mem_device); o[0] = n; }
kernel void a(device uint* o [[buffer(0)]], uint n [[threads_per_grid]]) { o[0] = n; }
