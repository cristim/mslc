// MS-33: which bias values does a constexpr sampler accept (compile with 100, -100; print diagnostics) //! grid 1; buffer 0 float 4 0; texture 0 2d r32float 4 4 1 3 iota
kernel void k(texture2d<float> t [[texture(0)]], device float4 *o [[buffer(0)]]) { constexpr sampler s(bias(100.0f)); constexpr sampler m(bias(-100.0f)); o[0] = t.sample(s, float2(0.125)) + t.sample(m, float2(0.125)); }
