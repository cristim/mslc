// interleave and deinterleave on every pair, on random and edge inputs, against an Apple GPU.
#include <metal_stdlib>
using namespace metal;
// RUN: grid=64 local=8 seed=11 cases=3 elems=512
// NEEDS-METAL: 4.1

kernel void interleave_all(
    device const uchar* c [[buffer(0)]], device ushort* oc [[buffer(1)]],
    device const ushort* s [[buffer(2)]], device uint* os [[buffer(3)]],
    device const uint* u [[buffer(4)]], device ulong* ou [[buffer(5)]],
    device const uchar2* c2 [[buffer(6)]], device ushort* oc2 [[buffer(7)]],
    device const ushort2* s2 [[buffer(8)]], device uint* os2 [[buffer(9)]],
    device const uint2* u2 [[buffer(10)]], device ulong* ou2 [[buffer(11)]],
    uint i [[thread_position_in_grid]]) {
    oc[i] = interleave(c[i], c[i + 64]);
    os[i] = interleave(s[i], s[i + 64]);
    ou[i] = interleave(u[i], u[i + 64]);
    oc2[i] = interleave(c2[i]);
    os2[i] = interleave(s2[i]);
    ou2[i] = interleave(u2[i]);
}

kernel void deinterleave_all(
    device const ushort* s [[buffer(0)]], device uchar2* os [[buffer(1)]],
    device const uint* u [[buffer(2)]], device ushort2* ou [[buffer(3)]],
    device const ulong* l [[buffer(4)]], device uint2* ol [[buffer(5)]],
    uint i [[thread_position_in_grid]]) {
    os[i] = deinterleave(s[i]);
    ou[i] = deinterleave(u[i]);
    ol[i] = deinterleave(l[i]);
}

// Every ordered pair of 0, 1, all ones, the two alternating patterns and the top bit, and the same patterns
// taken apart again.
kernel void interleave_edges(
    device ushort* oc [[buffer(0)]], device uint* os [[buffer(1)]], device ulong* ou [[buffer(2)]],
    device uchar2* dc [[buffer(3)]], device ushort2* ds [[buffer(4)]], device uint2* du [[buffer(5)]],
    uint i [[thread_position_in_grid]]) {
    const uint v[6] = { 0u, 1u, 0xFFFFFFFFu, 0x55555555u, 0xAAAAAAAAu, 0x80808080u };
    const ulong w[6] = { 0ul, 1ul, 0xFFFFFFFFFFFFFFFFul, 0x5555555555555555ul, 0xAAAAAAAAAAAAAAAAul,
        0x8000000080000000ul };
    const uint a = v[i % 6];
    const uint b = v[(i / 6) % 6];
    oc[i] = interleave((uchar)a, (uchar)b);
    os[i] = interleave((ushort)a, (ushort)b);
    ou[i] = interleave(a, b);
    dc[i] = deinterleave((ushort)w[i % 6]);
    ds[i] = deinterleave((uint)w[i % 6]);
    du[i] = deinterleave(w[i % 6]);
}
