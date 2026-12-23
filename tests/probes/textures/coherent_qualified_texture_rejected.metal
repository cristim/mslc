// EXPECT: error texture takes memory_coherence_device
// coherent written on a texture type would be lost.
kernel void k(coherent texture2d<float> t [[texture(0)]], device float4 *o [[buffer(0)]]) { constexpr sampler s; o[0] = t.sample(s, float2(0), level(0)); }
