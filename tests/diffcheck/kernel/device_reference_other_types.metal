// Device references to atomics, and T deduced from a device argument.
// Copyright (C) 2026 Lubos Dolezel
#include <metal_stdlib>
using namespace metal;
// RUN: grid=32 local=8 seed=1 cases=3 elems=256

struct S { int n; atomic_int a; };

static void add(device atomic_int &a, int x) { atomic_fetch_add_explicit(&a, x, memory_order_relaxed); }
template <typename T> static void bump(device T &x, T by) { x += by; }

kernel void device_reference_other_types(
    device const int* in [[buffer(0)]],
    device int* out [[buffer(1)]],
    uint i [[thread_position_in_grid]])
{
    device S *s = (device S *)out;
    atomic_store_explicit(&s[i].a, in[i], memory_order_relaxed);
    add(s[i].a, in[i + 32]);
    bump(s[i].n, in[i + 64]);
    bump(out[64 + i], in[i + 96]);
    atomic_fetch_add_explicit((device atomic_uint *)&out[128 + (i & 3)], 1, memory_order_relaxed);
}
