// Threadgroup pointer locals into a threadgroup array and a [[threadgroup(0)]] argument: a pointer at the thread's own
// slot, a neighbour read through p[1] and *(p - 1), and a stepped pointer, across a barrier.
#include <metal_stdlib>
using namespace metal;
// RUN: grid=32 local=8 seed=1 cases=3 elems=256

kernel void pointer_local_threadgroup_array(
    device const int* in [[buffer(0)]],
    device int* out [[buffer(1)]],
    threadgroup int* scratch [[threadgroup(0)]],
    uint i [[thread_position_in_grid]],
    uint l [[thread_position_in_threadgroup]])
{
    threadgroup int tile[8];
    threadgroup int* mine = &tile[l];
    *mine = in[i];
    threadgroup int* s = scratch + l;
    *s = in[i] * 2;
    threadgroup_barrier(mem_flags::mem_threadgroup);
    threadgroup int* next = tile + (l + 1) % 8;
    int sum = *mine + *next + s[0];
    threadgroup int* w = tile;
    for (uint k = 0; k < l; ++k) { sum += *w++; }
    threadgroup_barrier(mem_flags::mem_threadgroup);
    *mine += sum;
    threadgroup_barrier(mem_flags::mem_threadgroup);
    out[i] = tile[(l + 3) % 8] + sum;
}
