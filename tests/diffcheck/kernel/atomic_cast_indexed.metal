// Atomics through an indexed or stepped cast of plain device memory.
// Copyright (C) 2026 Lubos Dolezel
#include <metal_stdlib>
using namespace metal;
// RUN: grid=32 local=8 seed=1 cases=3 elems=256

struct S { int n[4]; };

kernel void atomic_cast_indexed(
    device const int* in [[buffer(0)]],
    device int* out [[buffer(1)]],
    uint i [[thread_position_in_grid]])
{
    atomic_fetch_add_explicit(&((device atomic_int*)out)[i & 3], in[i], memory_order_relaxed);
    atomic_fetch_add_explicit((device atomic_int*)out + 8 + (i & 7), in[i + 32], memory_order_relaxed);
    atomic_fetch_add_explicit(16 + (device atomic_int*)out, in[i + 64], memory_order_relaxed);
    atomic_fetch_add_explicit((device atomic_int*)(out + 40) - int(1 + (i & 3)), 1, memory_order_relaxed);
    device S* s = (device S*)(out + 64);
    atomic_store_explicit((device atomic_int*)&s[i].n[0] + (i & 3), in[i + 96], memory_order_relaxed);
}
