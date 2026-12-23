// EXPECT: error the cast makes it const
// Only a load reads through a const atomic pointer.
// Copyright (C) 2026 Lubos Dolezel
#include <metal_stdlib>
using namespace metal;
kernel void k(device uint *o [[buffer(0)]]) { atomic_store_explicit((const device atomic_uint *)o, 1u, memory_order_relaxed); }
