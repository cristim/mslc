// EXPECT: valid
// A fetch and a sample of a plain texture are non-private in such a module too, so barriers order them.
kernel void k(coherent device float4 *o [[buffer(0)]], texture2d<float, access::read> r [[texture(0)]], texture2d<float> s [[texture(1)]]) {
    constexpr sampler m;
    o[0] = r.read(uint2(0)) + s.sample(m, float2(0), level(0)) + s.gather(m, float2(0));
}
// DISASM-MATCH: OpImageFetch [^\n]*NonPrivateTexel
// DISASM-MATCH: OpImageSampleExplicitLod [^\n]*NonPrivateTexel
// DISASM-MATCH: OpImageGather [^\n]*NonPrivateTexel
