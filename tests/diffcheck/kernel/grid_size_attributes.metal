// threads_per_grid, dispatch_threads_per_threadgroup and thread_execution_width with a uniform dispatch, so
// mslc's lack of a partial threadgroup does not show. A simdgroup is 32 lanes on Apple and the device's width
// on lavapipe, so the width is written as whether it gives the simdgroup count of the 12-thread threadgroup.
#include <metal_stdlib>
using namespace metal;
// RUN: grid=48 local=12 cases=1 elems=768

kernel void grid_size_attributes(
    device uint* o [[buffer(0)]],
    uint3 i [[thread_position_in_grid]],
    uint3 n [[threads_per_grid]],
    ushort3 d [[dispatch_threads_per_threadgroup]],
    ushort3 t [[threads_per_threadgroup]],
    uint width [[thread_execution_width]],
    uint ns [[simdgroups_per_threadgroup]])
{
    o[i.x * 8 + 0] = n.x;
    o[i.x * 8 + 1] = n.y * 100 + n.z;
    o[i.x * 8 + 2] = d.x;
    o[i.x * 8 + 3] = d.y * 100 + d.z;
    o[i.x * 8 + 4] = t.x;
    o[i.x * 8 + 5] = ns == (12 + width - 1) / width;
}
