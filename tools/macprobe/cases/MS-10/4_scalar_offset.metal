// MS-10 request: compile only
kernel void k(texture2d<float> t [[texture(0)]], device float4 *o [[buffer(0)]]) { constexpr sampler s; o[0] = t.read(s, int2(1, 1), 4); }
