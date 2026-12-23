// EXPECT: valid
// matrix<T, C, R> and packed_vec<T, n> are the types floatCxR and packed_floatn (Metal 4.1, 2.3 and 2.2.3):
// the column count, the member offsets and the array stride in a buffer are those of the named types.
// DISASM-MATCH: OpTypeMatrix %v2float 3
// DISASM-MATCH: OpTypeMatrix %v3half 4
// DISASM-MATCH: OpMemberDecorate %[^ ]+ 0 Offset 0
// DISASM-MATCH: OpMemberDecorate %[^ ]+ 1 Offset 12
// DISASM-MATCH: OpMemberDecorate %[^ ]+ 2 Offset 24
// DISASM-MATCH: OpMemberDecorate %[^ ]+ 3 Offset 48
// DISASM-MATCH: OpMemberDecorate %[^ ]+ 4 Offset 80
// DISASM-MATCH: OpMemberDecorate %[^ ]+ 2 MatrixStride 8
// DISASM-MATCH: OpMemberDecorate %[^ ]+ 3 MatrixStride 8
// DISASM-MATCH: ArrayStride 88
#include <metal_stdlib>
using namespace metal;
struct P {
  packed_vec<float, 3> a;
  packed_vec<float, 3> b;
  matrix<float, 3, 2> c;
  matrix<half, 4, 3> d;
  packed_vec<short, 3> e;
};
kernel void k(device const P* in [[buffer(0)]], device float* out [[buffer(1)]], uint i [[thread_position_in_grid]]) {
  out[i] = in[i].a.x + in[i].b.y + in[i].c[2][1] + float(in[i].d[3][2]) + float(in[i].e.z) + float(sizeof(P));
}
