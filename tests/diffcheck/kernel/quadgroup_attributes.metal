// The quadgroup attributes and dispatch_simdgroups_per_threadgroup on a threadgroup of 12 with a uniform
// dispatch, so mslc's lack of a partial last threadgroup does not show. The quad values are the same on every
// device. A simdgroup is 32 lanes on Apple and the device's width on lavapipe, so the simdgroup count is
// written as whether it equals ceil(12 / width), which both devices satisfy.
#include <metal_stdlib>
using namespace metal;
// RUN: grid=48 local=12 cases=1 elems=768

kernel void quadgroup_attributes(
    device uint* o [[buffer(0)]],
    uint i [[thread_position_in_grid]],
    uint tl [[thread_index_in_threadgroup]],
    uint width [[threads_per_simdgroup]],
    uint ql [[thread_index_in_quadgroup]],
    uint qg [[quadgroup_index_in_threadgroup]],
    uint nq [[quadgroups_per_threadgroup]],
    uint dq [[dispatch_quadgroups_per_threadgroup]],
    uint ds [[dispatch_simdgroups_per_threadgroup]])
{
    o[i * 8 + 0] = tl;
    o[i * 8 + 1] = ql;
    o[i * 8 + 2] = qg;
    o[i * 8 + 3] = nq;
    o[i * 8 + 4] = dq;
    o[i * 8 + 5] = ds == (12 + width - 1) / width;
    o[i * 8 + 6] = ql == (tl & 3) && qg == (tl >> 2);
}
