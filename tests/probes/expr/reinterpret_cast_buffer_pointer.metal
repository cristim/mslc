// EXPECT: valid
// DISASM-MATCH: OpBitcast %_ptr_PhysicalStorageBuffer
// reinterpret_cast to a device or constant pointer is the pointer cast the C-style form is.
// Copyright (C) 2026 Lubos Dolezel
#include <metal_stdlib>
using namespace metal;
kernel void reinterpret_cast_buffer_pointer(device float *o [[buffer(0)]], constant float *c [[buffer(1)]],
    uint i [[thread_position_in_grid]]) {
    device uint *u = reinterpret_cast<device uint *>(o);
    u[i] = 1;
    o[1] = reinterpret_cast<constant uint *>(c)[2];
    reinterpret_cast<device half2 *>(o + 1)->x = 1;
    *reinterpret_cast<device float4 *>(o) = 1;
}
