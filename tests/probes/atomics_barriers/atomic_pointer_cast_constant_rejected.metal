// EXPECT: error converts between mismatching address spaces
// Apple rejects a change of address space.
// Copyright (C) 2026 Lubos Dolezel
#include <metal_stdlib>
using namespace metal;
kernel void k(constant uint *c [[buffer(0)]]) { atomic_fetch_add_explicit((device atomic_uint *)c, 1u, memory_order_relaxed); }
