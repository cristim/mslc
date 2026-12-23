// Atomic functions on casts of plain buffer and threadgroup memory to atomic pointers.
// Copyright (C) 2026 Lubos Dolezel
#include <metal_stdlib>
using namespace metal;
// RUN: grid=32 local=8 seed=1 cases=3 elems=256

struct S { uint count; int sum[3]; };

kernel void atomic_pointer_casts(
    device const int* in [[buffer(0)]],
    device uint* out [[buffer(1)]],
    uint i [[thread_position_in_grid]],
    uint l [[thread_position_in_threadgroup]],
    uint g [[threadgroup_position_in_grid]])
{
    device S *s = (device S *)out;
    // A barrier orders a threadgroup only, so each group counts in its own element.
    if (l == 0) {
        atomic_store_explicit((device atomic_uint *)&s[g].count, 0u, memory_order_relaxed);
    }
    threadgroup uint shared;
    if (l == 0) {
        atomic_store_explicit((threadgroup atomic_uint *)&shared, 0u, memory_order_relaxed);
    }
    threadgroup_barrier(mem_flags::mem_threadgroup | mem_flags::mem_device);
    atomic_fetch_add_explicit((volatile device atomic_uint *)&s[g].count, 1u, memory_order_relaxed);
    atomic_fetch_add_explicit((threadgroup atomic_uint *)&shared, (uint)(in[i] & 15), memory_order_relaxed);
    atomic_fetch_max_explicit((device atomic_uint *)(out + 64 + g), (uint)(in[i] & 1023), memory_order_relaxed);
    threadgroup_barrier(mem_flags::mem_threadgroup | mem_flags::mem_device);
    if (l == 0) {
        out[96 + g] = shared;
    }
    // An int place as an atomic_uint.
    device int *plain = (device int *)out;
    atomic_fetch_add_explicit((device atomic_uint *)&plain[128 + g], 1u, memory_order_relaxed);
}
