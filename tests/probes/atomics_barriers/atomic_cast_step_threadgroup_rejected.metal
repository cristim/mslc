// Threadgroup memory has no address to step from.
// EXPECT: error step from a cast to a device atomic pointer only
// Copyright (C) 2026 Lubos Dolezel
#include <metal_stdlib>
using namespace metal;

kernel void k(device int* out [[buffer(0)]], uint i [[thread_position_in_grid]])
{
    threadgroup int g[4];
    g[0] = 0;
    atomic_fetch_add_explicit(&((threadgroup atomic_int*)&g[0])[i & 3], 1, memory_order_relaxed);
    out[i] = g[0];
}
