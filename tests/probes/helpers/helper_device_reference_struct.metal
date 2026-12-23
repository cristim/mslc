// EXPECT: valid
// DISASM-MATCH: OpTypeFunction %void %_ptr_PhysicalStorageBuffer
// A device struct and a const device matrix are passed to a helper as their addresses, and written through.
// Copyright (C) 2026 Lubos Dolezel
#include <metal_stdlib>
using namespace metal;
struct S { float a; float3 b; };
static void f(device S &s, const device float &x, device const float4x4 &m) { s.a += x + m[0][0]; s.b *= 2.0; }
kernel void helper_device_reference_struct(device S *u [[buffer(0)]], device float4x4 &m [[buffer(1)]],
    uint i [[thread_position_in_grid]]) { f(u[i], u[0].a, m); }
