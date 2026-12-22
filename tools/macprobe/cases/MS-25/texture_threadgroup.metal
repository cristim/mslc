// MS-25: coherent, texture threadgroup //! std 3.2
kernel void k(device float4 *o [[buffer(0)]], texture2d<float, access::read_write, memory_coherence_threadgroup> t [[texture(0)]]) { o[0] = t.read(uint2(0)); }
