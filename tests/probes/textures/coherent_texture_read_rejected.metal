// EXPECT: error reads are sampled-image fetches
// Apple compiles this; mslc cannot make a sampled-image fetch visible.
kernel void k(device float4 *o [[buffer(0)]], texture2d<float, access::read, memory_coherence_device> t [[texture(0)]]) {
    o[0] = t.read(uint2(0));
}
