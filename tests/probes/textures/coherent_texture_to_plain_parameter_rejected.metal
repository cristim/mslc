// EXPECT: error which is not a texture2d<float, access::read_write>
// A coherent texture does not convert to a plain texture parameter.
float4 load(texture2d<float, access::read_write> t) { return t.read(uint2(0)); }
kernel void k(device float4 *o [[buffer(0)]], texture2d<float, access::read_write, memory_coherence_device> t [[texture(0)]]) {
    o[0] = load(t);
}
