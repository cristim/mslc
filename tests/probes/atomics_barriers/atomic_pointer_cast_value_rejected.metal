// EXPECT: error its pointee is an atomic
// Only an atomic function takes such a cast; a pointer local of one is not lowered.
// Copyright (C) 2026 Lubos Dolezel
#include <metal_stdlib>
using namespace metal;
kernel void k(device uint *o [[buffer(0)]]) { device atomic_uint *a = (device atomic_uint *)o; atomic_fetch_add_explicit(a, 1u, memory_order_relaxed); }
