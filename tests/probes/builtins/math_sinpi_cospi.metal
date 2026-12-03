// EXPECT: valid
// sinpi and cospi have no GLSL.std.450 instruction: the argument is reduced to [-1, 1], folded
// onto [0, 0.5], and the Sin or Cos taken there. Float, half vectors and the spelled namespaces.
// DISASM-MATCH: OpExtInst %v4float %[0-9]+ Sin %
// DISASM-MATCH: OpExtInst %v4float %[0-9]+ Cos %
// DISASM-MATCH: OpExtInst %float %[0-9]+ RoundEven %
// DISASM-MATCH: OpFConvert %v4half %
// DISASM-NOT: OpFRem
#include <metal_stdlib>
using namespace metal;
kernel void math_sinpi_cospi(
    device const float4* f [[buffer(0)]],
    device const half4* h [[buffer(1)]],
    device float4* fout [[buffer(2)]],
    device half4* hout [[buffer(3)]],
    uint i [[thread_position_in_grid]])
{
    float4 a = f[i];
    half4 b = h[i];
    fout[i] = sinpi(a) + cospi(a) + float4(sinpi(a.x), cospi(a.y), 0.0f, 0.0f);
    hout[i] = sinpi(b) + cospi(b);
    fout[i + 1] = metal::fast::sinpi(a) + metal::precise::cospi(a);
}
