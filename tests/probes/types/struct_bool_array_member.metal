// EXPECT: valid
// DISASM-MATCH: OpDecorate %[^ ]+ ArrayStride 1
// Array members of bools and bool vectors in a buffer struct are bytes.
// Copyright (C) 2026 Lubos Dolezel
#include <metal_stdlib>
using namespace metal;
struct S { bool b[5]; bool3 v[2]; };
kernel void struct_bool_array_member(device S *s [[buffer(0)]], constant S &c [[buffer(1)]],
    uint i [[thread_position_in_grid]]) {
    s[0].b[i] = !s[0].b[2];
    s[0].v[1] = c.v[i];
    S local = s[0];
    local.b[1] = local.b[0];
    s[1] = local;
}
