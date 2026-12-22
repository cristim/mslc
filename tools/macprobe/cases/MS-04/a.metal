// MS-04 request: indices of a texture array without attribute
kernel void a(array<texture2d<float>, 3> t, texture2d<float> x [[texture(1)]], device float4 *o [[buffer(0)]]) { o[0] = t[0].read(uint2(0)) + x.read(uint2(0)); }
