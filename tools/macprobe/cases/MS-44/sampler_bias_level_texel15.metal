// MS-44: MS-29 level() again at texel 15, so a bias would show (level 1 is unwritten) //! grid 1; buffer 0 float 4 0; texture 0 2d r32float 4 4 1 3 iota
kernel void k(texture2d<float> t [[texture(0)]], device float4 *o [[buffer(0)]]) { constexpr sampler s(filter::nearest, mip_filter::nearest, bias(1.0f)); o[0] = t.sample(s, float2(0.875), level(0.0f)); }
