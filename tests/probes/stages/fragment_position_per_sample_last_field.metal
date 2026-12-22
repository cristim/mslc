// EXPECT: valid
// DISASM-CAPTURE: (%[0-9]+) = OpVectorShuffle %v4float %[0-9]+ %[0-9]+ 0 1 4 5
// DISASM-MATCH-CAPTURED: OpCompositeConstruct %_struct_[0-9]+ %[0-9]+ %[0-9]+ $1
//
// The [[position]] field is found wherever it is in the struct, also after a [[color(n)]] one (MSL 5.5).
struct In { float4 c [[color(0)]]; float2 u; float4 p [[position]]; };

fragment float4 position_per_sample_last_field(In in [[stage_in]], uint s [[sample_id]])
{
    return in.p + in.c + in.u.x + float4(float(s));
}
