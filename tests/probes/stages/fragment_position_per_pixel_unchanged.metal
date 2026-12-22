// EXPECT: valid
// DISASM-CAPTURE: (%[0-9]+) = OpExtInst %v2float %[0-9]+ Floor %[0-9]+
// DISASM-NO-MATCH: Floor.*Floor
// DISASM-NO-MATCH: OpLoad %v4float %gl_FragCoord_0.*Floor
// DISASM-ENTRY-BUILTINS: per_pixel FragCoord, SampleMask
//
// Two entry points: only the first, per-sample one is corrected. A centroid input,
// [[sample_mask]] and [[color(0)]] as mslc reads it (a single-sampled input attachment) do not make Vulkan run
// per sample, so FragCoord stays as it is in the other one.
struct In { float a [[user(locn0), centroid_perspective]]; };

fragment float4 per_sample(float4 p [[position]], uint s [[sample_id]])
{
    return p + float4(float(s));
}

fragment float4 per_pixel(In in [[stage_in]], float4 p [[position]], uint m [[sample_mask]],
    float4 c [[color(0)]])
{
    return p * in.a + c + float4(float(m));
}
