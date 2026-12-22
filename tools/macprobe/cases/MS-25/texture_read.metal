// MS-25: coherent, texture read //! std 3.2
kernel void k(device float4 *o [[buffer(0)]], texture2d<float, access::read, memory_coherence_device> t [[texture(0)]]) { o[0] = t.read(uint2(0)); }
