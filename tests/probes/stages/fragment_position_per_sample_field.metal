// EXPECT: valid
// DISASM-CAPTURE: (%[0-9]+) = OpLoad %v4float %gl_FragCoord
// DISASM-CAPTURE: (%[0-9]+) = OpExtInst %v2float %[0-9]+ Floor %[0-9]+
// DISASM-CAPTURE: (%[0-9]+) = OpVectorShuffle %v4float %[0-9]+ %[0-9]+ 0 1 4 5
// DISASM-MATCH-CAPTURED: OpVectorShuffle %v2float $1 $1 0 1
// DISASM-MATCH-CAPTURED: OpFAdd %v2float $2 %[0-9]+
// DISASM-MATCH-CAPTURED: OpCompositeConstruct %_struct_[0-9]+ $3
//
// A [[position]] stage_in field of a function that takes [[sample_id]] is the pixel centre (MSL 5.5), and the
// struct the body and its helpers read holds the corrected value.
struct In { float4 p [[position]]; };

float4 pass(In in) { return in.p; }

fragment float4 position_per_sample_field(In in [[stage_in]], uint s [[sample_id]])
{
    return pass(in) + float4(float(s));
}
