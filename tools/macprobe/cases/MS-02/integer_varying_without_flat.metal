// MS-02 request: integer varying without flat //! std 3.1
struct I{float4 pos [[position]]; int c;}; fragment float4 f(I in [[stage_in]]){return float4(in.c);}
