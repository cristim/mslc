// EXPECT: valid; [[position]] must stay the pixel centre under sample_id (MSL 5.4, 5.5), so a bare FragCoord load is a wrong value
struct F { float4 p [[position, center_no_perspective]]; uint s [[sample_id]]; };
fragment float4 f(F i [[stage_in]]) { return float4(fract(i.p.xy), float(i.s), 1.0); }
