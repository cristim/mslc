// MS-25: coherent, texture to plain parameter //! std 3.2
float4 f(texture2d<float, access::read_write> t) { return t.read(uint2(0)); } kernel void k(device float4 *o [[buffer(0)]], texture2d<float, access::read_write, memory_coherence_device> t [[texture(0)]]) { o[0] = f(t); }
