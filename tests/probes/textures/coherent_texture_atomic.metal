// EXPECT: valid
// Image atomics and the fence of a coherent texture.
kernel void k(texture2d<uint, access::read_write, memory_coherence_device> t [[texture(0)]]) { t.atomic_fetch_add(uint2(0), uint4(1)); t.fence(); t.write(t.read(uint2(0)), uint2(1)); }
// DISASM-MATCH: OpAtomicIAdd %uint %[0-9A-Za-z_]+ %uint_1[_0-9]* %uint_0
