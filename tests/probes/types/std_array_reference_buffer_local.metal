// EXPECT: valid
// A local "device array<T, N>&" names the array in the buffer (MSL 4, 2.12): elements, a copy and an assignment.
// DISASM-MATCH: OpMemberDecorate %_struct_[0-9]+ 1 Offset 4[^0-9]
// DISASM-MATCH: OpMemberDecorate %_struct_[0-9]+ 2 Offset 20[^0-9]
// DISASM-MATCH: OpDecorate %[0-9A-Za-z_]+ ArrayStride 16[^0-9]
// DISASM-CAPTURE: (%[0-9]+) = OpAccessChain %_ptr_PhysicalStorageBuffer_uint %[0-9]+ %int_1[^_0-9]
// DISASM-CAPTURE: (%[0-9]+) = OpBitcast %uint %int_7[^_0-9]
// DISASM-MATCH-CAPTURED: OpStore $1 $2 Aligned 4[^0-9]
#include <metal_stdlib>
using namespace metal;
struct S { uint pad; array<uint, 4> v; array<array<uint, 4>, 2> m; };
kernel void k(device S *s [[buffer(0)]], constant S &c [[buffer(1)]], device uint *o [[buffer(2)]],
    uint i [[thread_position_in_grid]]) {
    device array<uint, 4> &r = s->v;
    r[1] = 7;
    r[i] += 2;
    device auto &a = s->v;
    const device array<uint, 4> &q = a;
    constant array<uint, 4> &k4 = c.v;
    array<uint, 4> local = r;
    r = k4;
    device array<array<uint, 4>, 2> &m = s->m;
    m[1][2] = q[i];
    m[0] = local;
    device array<uint, 4> &row = s->m[1];
    row[3] = 9;
    o[0] = local[1] + q[2] + k4[i] + r.size() + m[1][i] + sizeof(r);
}
