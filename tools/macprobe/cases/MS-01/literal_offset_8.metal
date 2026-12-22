// MS-01 request: literal sample offset 8 //! grid 32; buffer 0 float 4; texture 0 2d rgba8unorm 8 8 1 1 zero
kernel void k(device float4*o [[buffer(0)]], texture2d<float> t [[texture(0)]]) { constexpr sampler s; o[0]=t.sample(s,float2(0),level(0),int2(8,0)); }
