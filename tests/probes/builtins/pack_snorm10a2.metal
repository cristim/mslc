// EXPECT: valid
// MSL 6.15's snorm10a2 functions on float and half: signed fields are rounded to even, converted with their sign
// and masked to their width, and come back through an arithmetic shift.
// DISASM: OpConvertFToS
// DISASM: OpShiftRightArithmetic
// DISASM: OpFConvert %v4half
#include <metal_stdlib>
using namespace metal;
kernel void k(device uint* o [[buffer(0)]], device float4* f [[buffer(1)]], device half4* h [[buffer(2)]]) {
    o[0] = pack_float_to_snorm10a2(f[0]);
    o[1] = pack_half_to_snorm10a2(h[0]);
    f[1] = unpack_snorm10a2_to_float(o[2]);
    h[1] = unpack_snorm10a2_to_half(o[3]);
}
