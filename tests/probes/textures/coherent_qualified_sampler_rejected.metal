// EXPECT: error texture takes memory_coherence_device
// coherent written on a sampler would be lost.
kernel void k(coherent sampler s [[sampler(0)]], texture2d<float> t [[texture(0)]], device float4 *o [[buffer(0)]]) { o[0] = t.sample(s, float2(0), level(0)); }
