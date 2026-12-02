// EXPECT: error has [[clip_distance]], which Apple's compiler does not allow in a fragment function's [[stage_in]] struct
// Negative control: Apple reports "type 'V' is not valid for attribute 'stage_in'" for this struct.
struct V { float4 p [[position]]; float c [[clip_distance]] [2]; };
fragment float4 fragment_clip_distance_stage_in_rejected(V in [[stage_in]]) { return float4(in.c[0]); }
