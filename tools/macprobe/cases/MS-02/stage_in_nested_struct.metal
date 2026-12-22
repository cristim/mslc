// MS-02 request: stage_in member is a nested structure //! std 3.1
struct S{float x;}; struct I{float4 pos [[position]]; S c;}; fragment float4 f(I in [[stage_in]]){return float4(in.c.x);}
