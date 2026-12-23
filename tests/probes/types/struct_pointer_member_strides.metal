// EXPECT: valid
// DISASM-MATCH: OpIMul %ulong %[0-9]+ %ulong_12
// DISASM-MATCH: OpIMul %ulong %[0-9]+ %ulong_16
// DISASM-MATCH: OpIMul %ulong %[0-9]+ %ulong_64
// Vector, packed vector, matrix and bool pointees: arrow swizzles, steps in Metal's strides and copies.
#include <metal_stdlib>
using namespace metal;
struct S { device float3 *v; device packed_float3 *k; device float4x4 *m; device bool *b; };
kernel void struct_pointer_member_strides(device S &s [[buffer(0)]], device S &d [[buffer(1)]],
    device float *o [[buffer(2)]], uint i [[thread_position_in_grid]])
{
    o[0] = s.v->x + s.k->y + (s.k + i)[0].z + (s.m + 1)[0][2].w;
    s.v->y = 3.0;
    s.k->z += 1.0;
    d.v = s.v + 1;
    d.k = s.k + i;
    d.m = s.m - 1;
    d.b = s.b;
    s.b[i] = !d.b[0];
}
