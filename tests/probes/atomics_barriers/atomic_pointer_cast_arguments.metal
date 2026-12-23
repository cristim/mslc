// EXPECT: valid
// DISASM-MATCH: OpAtomicIAdd
// DISASM-MATCH: OpAtomicStore
// DISASM-MATCH: OpAtomicCompareExchange
// An atomic function takes a cast of plain uint, int or float memory to an atomic pointer.
// Copyright (C) 2026 Lubos Dolezel
#include <metal_stdlib>
using namespace metal;
struct U { uint c; int d[4]; };
kernel void atomic_pointer_cast_arguments(device U &u [[buffer(0)]], device float *o [[buffer(1)]], device uint *n [[buffer(2)]],
    uint i [[thread_position_in_grid]]) {
    atomic_fetch_add_explicit((volatile device atomic_uint *)&u.c, 1u, memory_order_relaxed);
    atomic_fetch_add_explicit((device atomic_int *)&u.d[i & 3], 1, memory_order_relaxed);
    atomic_fetch_add_explicit((device atomic_float *)&o[1], 1.0, memory_order_relaxed);
    atomic_fetch_add_explicit((device atomic_uint *)n, 1u, memory_order_relaxed);
    atomic_fetch_max_explicit((device atomic_uint *)(n + 1), 3u, memory_order_relaxed);
    atomic_fetch_add_explicit((device atomic_int *)o, 1, memory_order_relaxed);
    uint expected = 0;
    atomic_compare_exchange_weak_explicit((device atomic_uint *)&n[i], &expected, 1u, memory_order_relaxed,
        memory_order_relaxed);
    o[0] = atomic_load_explicit((const device atomic_uint *)n, memory_order_relaxed);
    atomic_fetch_add_explicit(reinterpret_cast<device atomic_uint *>(&n[i]), 1u, memory_order_relaxed);
    threadgroup uint s;
    atomic_store_explicit((threadgroup atomic_uint *)&s, 0u, memory_order_relaxed);
    atomic_fetch_add_explicit((threadgroup atomic_uint *)&s, 1u, memory_order_relaxed);
}
