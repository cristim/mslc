// EXPECT: valid
// DISASM: OpCapability SampleRateShading
// DISASM-CAPTURE: (%[0-9]+) = OpLoad %v4float %gl_FragCoord
// DISASM-CAPTURE: (%[0-9]+) = OpExtInst %v2float %[0-9]+ Floor (%[0-9]+)
// DISASM-CAPTURE: (%[0-9]+) = OpVectorShuffle %v4float (%[0-9]+) %[0-9]+ 0 1 4 5
// DISASM-MATCH-CAPTURED: $3 = OpVectorShuffle %v2float $1 $1 0 1
// DISASM-MATCH-CAPTURED: $5 = OpFAdd %v2float $2 %[0-9]+
// DISASM-MATCH-CAPTURED: $4 = OpVectorShuffle %v4float $5 $1 0 1 4 5
// DISASM-MATCH-CAPTURED: OpStore %[A-Za-z0-9_]+ $4
// DISASM-MATCH: OpConstantComposite %v2float %float_0_5 %float_0_5
//
// MSL 5.5: only the inputs with sample access differ between the samples of a pixel, so [[position]] is at the
// pixel centre. Vulkan's FragCoord.xy is the sample's place then, and floor + 0.5 takes it to the centre; a
// helper gets the corrected value too. The parameter comes before [[sample_id]] on purpose.
float4 pass(float4 p) { return p; }

fragment float4 position_per_sample_parameter(float4 p [[position]], uint s [[sample_id]])
{
    return pass(p) + float4(float(s));
}
