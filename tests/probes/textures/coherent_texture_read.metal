// EXPECT: valid
// MSL 4.8: read() on a coherent access::read texture. The fetch is non-private, and sees a write through the barrier.
kernel void k(coherent device float4 *o [[buffer(0)]], texture2d<float, access::write> w [[texture(0)]], texture2d<float, access::read, memory_coherence_device> r [[texture(1)]], uint i [[thread_index_in_threadgroup]]) { w.write(float4(i), uint2(i, 0)); threadgroup_barrier(mem_flags::mem_texture); o[i] = r.read(uint2(i ^ 1, 0)); }
// DISASM-MATCH: OpImageFetch %v4float %[0-9A-Za-z_]+ %[0-9A-Za-z_]+ Lod[|]NonPrivateTexel
