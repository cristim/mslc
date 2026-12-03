// EXPECT: valid
// ldexp is GLSL Ldexp with the exponent clamped, frexp and modf are FrexpStruct and ModfStruct whose
// second member is stored to the out argument, and sincos is Sin and Cos. Float, half, vectors, the
// exponent as a scalar beside a vector, and the fast and precise spellings.
// DISASM-MATCH: OpExtInst %v4float %[0-9]+ Ldexp %
// DISASM-MATCH: OpExtInst %[0-9a-zA-Z_]+ %[0-9]+ FrexpStruct %
// DISASM-MATCH: OpExtInst %[0-9a-zA-Z_]+ %[0-9]+ ModfStruct %
// DISASM-MATCH: OpExtInst %half %[0-9]+ Sin %
// DISASM-MATCH: OpExtInst %half %[0-9]+ Cos %
#include <metal_stdlib>
using namespace metal;
kernel void math_exponent(
    device const float4* f [[buffer(0)]],
    device const half* h [[buffer(1)]],
    device float4* fout [[buffer(2)]],
    device half* hout [[buffer(3)]],
    device int4* eout [[buffer(4)]],
    uint i [[thread_position_in_grid]])
{
    float4 a = f[i];
    int4 e;
    float4 w;
    float4 m = frexp(a, e);
    float4 frac = modf(a, w);
    fout[i] = ldexp(m, e) + ldexp(a, 3) + ldexp(a, int4(1, 2, 3, 4)) + frac + w;
    eout[i] = e;
    half hs;
    half hc;
    half hsin = sincos(h[i], hc);
    int he;
    hout[i] = hsin + hc + frexp(h[i], he) + ldexp(h[i], he);
    float c;
    fout[i + 1].x = metal::fast::sincos(a.x, c) + c + metal::precise::ldexp(a.y, 2) + metal::fast::modf(a.z, c);
    eout[i + 1].x = int(c);
}
