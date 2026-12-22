// MS-30: does a sampler's bias apply to gradient2d() //! grid 1; buffer 0 float 4 0; texture 0 2d r32float 4 4 1 3 iota
kernel void k(texture2d<float> t [[texture(0)]], device float4 *o [[buffer(0)]]) { constexpr sampler s(filter::nearest, mip_filter::nearest, bias(1.0f)); o[0] = t.sample(s, float2(0.125), gradient2d(float2(0.25, 0), float2(0, 0.25))); }
