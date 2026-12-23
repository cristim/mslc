// EXPECT: valid
// t[2] of an array at texture(31) is Metal index 33: bit 1 of null word 1 and of sRGB write word 5.
// DISASM-MATCH: OpAccessChain %_ptr_PushConstant_uint %[0-9A-Za-z_]+ %uint_1
// DISASM-MATCH: OpAccessChain %_ptr_PushConstant_uint %[0-9A-Za-z_]+ %uint_5
// DISASM-NO-MATCH: OpAccessChain %_ptr_PushConstant_uint %[0-9A-Za-z_]+ %uint_4
// DISASM-MATCH: OpBitwiseAnd %uint %[0-9A-Za-z_]+ %uint_2(_[0-9]+)?[^0-9_]
#include <metal_stdlib>
using namespace metal;
kernel void k(array<texture2d<float, access::write>, 3> t [[texture(31)]]) {
    if (!is_null_texture(t[2])) t[2].write(float4(0.5), uint2(0));
}
