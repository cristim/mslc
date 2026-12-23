// EXPECT: error is not in the device address space
// A local has no device address.
// Copyright (C) 2026 Lubos Dolezel
#include <metal_stdlib>
using namespace metal;
kernel void k(device uint *o [[buffer(0)]]) { uint t = 0; atomic_fetch_add_explicit((device atomic_uint *)&t, 1u, memory_order_relaxed); o[0] = t; }
