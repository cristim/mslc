// A cast to a device atomic pointer can be indexed or stepped where an atomic function takes it.
// EXPECT: valid
// Copyright (C) 2026 Lubos Dolezel
#include <metal_stdlib>
using namespace metal;

struct S { int n[4]; uint m; };

kernel void k(device int* out [[buffer(0)]], device S* s [[buffer(1)]], uint i [[thread_position_in_grid]])
{
    atomic_fetch_add_explicit(&((device atomic_int*)out)[i & 3], 1, memory_order_relaxed);
    atomic_fetch_add_explicit((device atomic_int*)out + 4 + (i & 3), 1, memory_order_relaxed);
    atomic_fetch_add_explicit(8 + (device atomic_int*)out, 1, memory_order_relaxed);
    atomic_store_explicit((device atomic_int*)&s->n[0] + (i & 3), int(i), memory_order_relaxed);
    atomic_fetch_add_explicit(&((device atomic_uint*)&s[1].m)[0], 1u, memory_order_relaxed);
}
