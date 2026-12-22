// MS-25: coherent, texture sample //! std 3.2
kernel void k(device float4 *o [[buffer(0)]], texture2d<float, access::sample, memory_coherence_device> t [[texture(0)]]) { constexpr sampler s; o[0] = t.sample(s, float2(0), level(0)); }
