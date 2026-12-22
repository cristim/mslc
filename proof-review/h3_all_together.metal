// EXPECT: valid; grid pair uint3, threadgroup group ushort3, the two groups may differ in element type
#include <metal_stdlib>
using namespace metal;
kernel void k(device uint* o [[buffer(0)]], uint3 n [[threads_per_grid]], uint3 p [[thread_position_in_grid]],
  ushort3 d [[dispatch_threads_per_threadgroup]], ushort3 t [[threads_per_threadgroup]], ushort3 l [[thread_position_in_threadgroup]],
  ushort li [[thread_index_in_threadgroup]], ushort3 g [[threadgroup_position_in_grid]], uint3 gg [[threadgroups_per_grid]])
{ o[p.x] = n.x + d.y + t.z + l.x + li + g.x + gg.x; }
