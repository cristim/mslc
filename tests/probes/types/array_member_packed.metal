// EXPECT: valid
// A C array member of packed vectors steps 12 bytes (MSL 2.2.3, Table 2.4).
// DISASM-MATCH: OpDecorate %_arr__arr_float_uint_3_uint_4[_0-9]* ArrayStride 12[^0-9]
#include <metal_stdlib>
using namespace metal;
struct P { packed_float3 v[4]; float tail; };
static_assert(sizeof(P) == 52 && alignof(P) == 4, "layout");

kernel void array_member_packed(device float3 *out [[buffer(0)]],
    constant P &p [[buffer(1)]], uint i [[thread_position_in_grid]])
{
    out[i] = p.v[i & 3] + p.tail;
}
