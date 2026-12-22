// EXPECT: valid
// DISASM-CAPTURE: (%[0-9]+) = OpExtInst %v2float %[0-9]+ Floor %[0-9]+
// DISASM-CAPTURE: (%[0-9]+) = OpVectorShuffle %v4float %[0-9]+ %[0-9]+ 0 1 4 5
// DISASM-MATCH-CAPTURED: OpFAdd %v2float $1 %[0-9]+
// DISASM-MATCH-CAPTURED: OpCompositeConstruct %_struct_[0-9]+ $2 %[0-9]+
//
// A [[sample_no_perspective]] field makes the function per sample as well (MSL 5.4), so the [[position]] field
// beside it is taken to the pixel centre (MSL 5.5).
struct In {
    float4 p [[position]];
    float a [[user(locn0), sample_no_perspective]];
};

fragment float4 position_sample_no_perspective(In in [[stage_in]])
{
    return in.p * in.a;
}
