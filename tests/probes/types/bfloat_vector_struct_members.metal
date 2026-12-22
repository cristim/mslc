// EXPECT: valid
// REFLECT: "metal_index": 1
// MSL 2.2, 2.5: bfloat vector members of a struct, copied between a buffer and a local, and reached through pointers
// and a helper's pointer parameter.
// DISASM-MATCH: OpMemberDecorate %[_a-zA-Z0-9]+ 1 Offset 8
// DISASM-MATCH: OpMemberDecorate %[_a-zA-Z0-9]+ 2 Offset 16
// DISASM-MATCH: OpMemberDecorate %[_a-zA-Z0-9]+ 3 Offset 24
// DISASM-MATCH: OpMemberDecorate %[_a-zA-Z0-9]+ 4 Offset 28
// DISASM-MATCH: OpMemberDecorate %[_a-zA-Z0-9]+ 5 Offset 40
// DISASM-MATCH: ArrayStride 48
struct S { bfloat a; bfloat3 v; packed_bfloat3 p; bfloat2 w; packed_bfloat4 q; bfloat4 r; };
static_assert(sizeof(S) == 48 && alignof(S) == 8, "layout");
float first(device const bfloat3* p, device S* s) { return p->x + p[1].y + s->p.z; }
kernel void k(device S* s [[buffer(0)]], device bfloat3* b [[buffer(1)]], uint g [[thread_position_in_grid]]) {
    S local = s[g];
    local.p = local.v;
    s[g + 1] = local;
    s[g].p.x = local.r.w;
    s[g].q.yz = s[g].w;
    s[g].v = s[g].p + s[g].r.xyz;
    b[g] = first(b, s);
    b[g + 1] = (b + g)->zyx;
    *(b + g) = *(b + g + 1);
    device bfloat3& ref = b[g];
    ref.y = 2;
}
