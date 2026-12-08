// EXPECT: valid
// Apple forms asinh, acosh, atanh and tanh of a half in float and narrows, and a half beside an
// int the same way; a half-precision instruction overflows (asinh(3000h) is inf) or cancels.
// DISASM-MATCH: OpExtInst %float %[0-9]+ Asinh %
// DISASM-MATCH: OpExtInst %float %[0-9]+ Acosh %
// DISASM-MATCH: OpExtInst %float %[0-9]+ Atanh %
// DISASM-MATCH: OpExtInst %float %[0-9]+ Tanh %
// DISASM-MATCH: OpExtInst %float %[0-9]+ Pow %
// DISASM-MATCH: OpExtInst %v3float %[0-9]+ Atan2 %
// DISASM-NO-MATCH: OpExtInst %half %[0-9]+ (Asinh|Acosh|Atanh|Tanh|Pow|Atan2) %
// DISASM-NO-MATCH: OpExtInst %v3half %[0-9]+ (Asinh|Acosh|Atanh|Tanh|Pow|Atan2) %
#include <metal_stdlib>
using namespace metal;
kernel void math_half_widened(device half* h [[buffer(0)]], device half3* h3 [[buffer(1)]],
    device int* n [[buffer(2)]], uint i [[thread_position_in_grid]])
{
    h[0] = asinh(h[i]);
    h[1] = acosh(h[i]);
    h[2] = atanh(h[i]);
    h[3] = tanh(h[i]);
    h[4] = pow(h[i], n[i]);
    h3[0] = atan2(h3[i], n[i]);
}
