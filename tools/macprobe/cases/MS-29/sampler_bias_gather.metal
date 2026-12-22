// MS-32: does a sampler's bias change the level a gather reads //! grid 1; buffer 0 float 4 0; texture 0 2d r32float 4 4 1 3 iota
kernel void k(texture2d<float> t [[texture(0)]], device float4 *o [[buffer(0)]]) { constexpr sampler s(filter::nearest, mip_filter::nearest, bias(1.0f)); o[0] = t.gather(s, float2(0.25)); }
