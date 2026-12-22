// EXPECT: valid
// DISASM: OpCapability SignedZeroInfNanPreserve
// DISASM-CAPTURE: OpConvertFToS %int (%[0-9]+)
// DISASM-MATCH-CAPTURED: $1 = OpSelect %float %[0-9]+ %float_0[_0-9]* %[0-9]+
// DISASM-CAPTURE: OpConvertFToU %uint (%[0-9]+)
// DISASM-MATCH-CAPTURED: $2 = OpSelect %float %[0-9]+ %float_0[_0-9]* %[0-9]+
// DISASM-CAPTURE: OpConvertFToS %v3int (%[0-9]+)
// DISASM-MATCH-CAPTURED: $3 = OpSelect %v3float
// DISASM-CAPTURE: OpConvertFToS %short (%[0-9]+)
// DISASM-MATCH-CAPTURED: $4 = OpSelect %half
// DISASM-MATCH: OpIsNan %v3bool
// DISASM-MATCH: OpIsNan %bool
//
// MSL 8.6: a NaN converts to the integer 0. SPIR-V leaves OpConvertFToS and OpConvertFToU of a NaN
// undefined, so the value is replaced by zero first, for a cast and for an implicit conversion.
#include <metal_stdlib>
using namespace metal;
kernel void k(device const float* in [[buffer(0)]], device const half* h [[buffer(1)]], device int* out [[buffer(2)]],
    device uint* u [[buffer(3)]], device int3* v [[buffer(4)]], device short* s [[buffer(5)]])
{
    int implicit = in[0];
    out[0] = implicit;
    u[0] = uint(in[1]);
    v[0] = int3(float3(in[2], in[3], in[4]));
    s[0] = short(h[0]);
}
