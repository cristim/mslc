// EXPECT: valid
// DISASM: OpVectorTimesScalar
// DISASM: UMax
// DISASM: RoundEven
// DISASM-MATCH: OpConstantComposite %v3uint %uint_1983[_0-9]* %uint_1983[_0-9]* %uint_991
// DISASM-MATCH: OpConstantComposite %v3uint %uint_0[_0-9]* %uint_9[_0-9]* %uint_18
// DISASM-MATCH: OpConstantComposite %v3uint %uint_0[_0-9]* %uint_11[_0-9]* %uint_22
//
// MSL 2.7, 8.7.4 and 8.7.5: rg11b10f and rgb9e5 keep the first component in the lowest bits of a uint.
#include <metal_stdlib>
using namespace metal;

kernel void pixel_types_packed_float(device rg11b10f<half3> *p [[buffer(0)]], device rgb9e5<float3> *q [[buffer(1)]],
    device float3 *o [[buffer(2)]], uint i [[thread_position_in_grid]])
{
    half3 a = p[i];
    float3 b = q[i];
    p[i] = half3(b);
    q[i] = o[i];
    o[i] = float3(a) + b;
}
