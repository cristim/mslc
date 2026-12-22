// EXPECT: valid
// DISASM: OpUConvert
// DISASM: RoundEven
// DISASM: NoContraction
// DISASM: FindUMsb
// DISASM: OpShiftRightArithmetic
// DISASM: Pow
// DISASM: OpFOrdEqual
//
// MSL 2.7 and chapter 8: a load of a pixel data type is the ALU value of its bits, a store the reverse.
#include <metal_stdlib>
using namespace metal;

struct Foo { rgba8unorm<half4> a; rg16snorm<float2> b; };

kernel void pixel_types_conversions(device rgba8unorm<half4> *p [[buffer(0)]], device Foo *q [[buffer(1)]],
    device srgba8unorm<float4> *s [[buffer(2)]], device rgb10a2<float4> *t [[buffer(3)]],
    device r8snorm<half> *u [[buffer(4)]], device float4 *out [[buffer(5)]],
    uint i [[thread_position_in_grid]])
{
    rgba8unorm<half4> x = p[i];
    half4 v = q[i].a;
    p[i] = v * 0.5h;
    q[i].a = x;
    q[i].b = out[i].xy;
    float2 b = q[i].b;
    float4 c = s[i];
    s[i] = c + float4(b, 0.0, 0.0);
    float4 d = t[i];
    t[i] = d;
    half e = u[i];
    u[i] = e;
    threadgroup_barrier(mem_flags::mem_none);
    out[i] = all(p[i] == v) && any(c != s[i]) ? d : c;
}
