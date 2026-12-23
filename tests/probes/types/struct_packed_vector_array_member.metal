// EXPECT: valid
// DISASM-MATCH: OpDecorate %[^ ]+ ArrayStride 12
// Array members of packed vectors in a buffer struct step by the packed size.
// Copyright (C) 2026 Lubos Dolezel
#include <metal_stdlib>
using namespace metal;
struct S { packed_float3 p[4]; int n; };
kernel void struct_packed_vector_array_member(device S *s [[buffer(0)]], device float3 *o [[buffer(1)]],
    uint i [[thread_position_in_grid]]) {
    s[0].p[1] = float3(2.0f);
    s[0].p[i] += float3(1.0f);
    o[0] = s[0].p[1] + s[0].p[2];
    S local = s[0];
    local.p[3] = local.p[0];
    s[1] = local;
}
