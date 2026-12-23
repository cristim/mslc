// EXPECT: valid
// array<T, N> of packed vectors (MSL 2.12.1) in a buffer struct: each element is the packed vector's size and
// alignment (2.2.3), nested arrays included, and a member after it starts where Table 2.4 puts it.
// DISASM-MATCH: OpMemberDecorate %_struct_[0-9]+ 1 Offset 24[^0-9]
// DISASM-MATCH: OpMemberDecorate %_struct_[0-9]+ 2 Offset 32[^0-9]
// DISASM-MATCH: OpMemberDecorate %_struct_[0-9]+ 3 Offset 80[^0-9]
// DISASM-MATCH: OpMemberDecorate %_struct_[0-9]+ 4 Offset 88[^0-9]
// DISASM-MATCH: ArrayStride 12[^0-9]
// DISASM-MATCH: ArrayStride 8[^0-9]
// DISASM-MATCH: ArrayStride 6[^0-9]
// DISASM-MATCH: ArrayStride 24[^0-9]
// DISASM-MATCH: ArrayStride 92[^0-9]
// DISASM-MATCH: OpStore %[0-9]+ %[0-9]+ Aligned 4[^0-9]
// DISASM-MATCH: OpStore %[0-9]+ %[0-9]+ Aligned 2[^0-9]
#include <metal_stdlib>
using namespace metal;
struct S {
    array<packed_float3, 2> a;
    array<packed_float2, 1> b;
    array<array<packed_float3, 2>, 2> c;
    array<packed_half3, 1> d;
    float e;
};
static_assert(sizeof(array<packed_float3, 2>) == 24 && alignof(packed_float3) == 4, "packed array");
static_assert(sizeof(S) == 92 && alignof(S) == 4, "struct");

kernel void std_array_packed_layout(device S *p [[buffer(0)]], constant S &q [[buffer(1)]]) {
    p[0].a = p[1].a;
    p[0].c[1] = q.c[0];
    p[0].c = p[1].c;
    p[0].b = q.b;
    p[0].d = p[1].d;
    p[0].a[1] = q.a[0];
    p[0].a[0].x = 1.0;
    p[0].e = q.c[1][1].z + float(p[0].a.size());
}
