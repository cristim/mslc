// EXPECT: valid
// DISASM: OpCapability SampleRateShading
// DISASM-CAPTURE: (%[0-9]+) = OpExtInst %v2float %[0-9]+ Floor %[0-9]+
// DISASM-MATCH-CAPTURED: OpFAdd %v2float $1 %[0-9]+
//
// A [[sample_perspective]] input the body never reads: Vulkan may still run the function per sample, so
// [[position]] is taken to the pixel centre (MSL 5.5), which changes nothing if it does not.
struct In { float a [[user(locn0), sample_perspective]]; };

fragment float4 position_sample_input_unread(In in [[stage_in]], float4 p [[position]])
{
    return p;
}
