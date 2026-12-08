// EXPECT: valid
// fract is GLSL.std.450 Fract; a half one is held below 1 (math_fract_half_below_one).
// DISASM-MATCH: OpExtInst %float %[0-9]+ Fract %
// DISASM-MATCH: OpExtInst %v4float %[0-9]+ Fract %
kernel void math_fract(
    device const float* f [[buffer(0)]],
    device const half4* h [[buffer(1)]],
    device float* fout [[buffer(2)]],
    device half4* hout [[buffer(3)]],
    uint i [[thread_position_in_grid]])
{
    fout[i] = fract(f[i]);
    hout[i] = fract(h[i]);
}
