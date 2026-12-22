// MS-04 request: indices of a texture array without attribute
kernel void b(texture2d<float> x [[texture(1)]], array<texture2d<float>, 3> t, texture2d<float> y, device float4 *o [[buffer(0)]]) { o[0] = t[0].read(uint2(0)) + x.read(uint2(0)) + y.read(uint2(0)); }
