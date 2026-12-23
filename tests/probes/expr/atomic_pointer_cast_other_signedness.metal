// EXPECT: valid
// DISASM: OpConvertUToPtr
// A cast of an int place to atomic_uint goes through the integer address: NVIDIA's compiler crashes on a pointer
// bitcast there.
// Copyright (C) 2026 Lubos Dolezel
#include <metal_stdlib>
using namespace metal;
kernel void atomic_pointer_cast_other_signedness(device int *out [[buffer(0)]],
    uint i [[thread_position_in_grid]]) {
    atomic_fetch_add_explicit((device atomic_uint *)&out[i & 3], 1u, memory_order_relaxed);
}
