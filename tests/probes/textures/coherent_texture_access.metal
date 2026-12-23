// EXPECT: valid
// MSL 3.2 spec 2.9 and 4.8: a texture of memory_coherence_device. Storage image reads and writes of the module
// are non-private and made visible or available at Device scope, and the fence does both.
// DISASM: OpMemoryModel PhysicalStorageBuffer64 Vulkan
// DISASM-MATCH: OpImageRead %v4float %[0-9A-Za-z_]+ %[0-9A-Za-z_]+ MakeTexelVisible[|]NonPrivateTexel %uint_1[_0-9]*
// DISASM-MATCH: OpImageWrite %[0-9A-Za-z_]+ %[0-9A-Za-z_]+ %[0-9A-Za-z_]+ MakeTexelAvailable[|]NonPrivateTexel %uint_1[_0-9]*
// DISASM-MATCH: OpMemoryBarrier %uint_1[_0-9]* %uint_26632
float4 load(texture2d<float, access::read_write, memory_coherence_device> t) { return t.read(uint2(0)); }
kernel void k(texture2d<float, access::read_write, memory_coherence_device> t [[texture(0)]],
    texture2d<float, access::write, metal::memory_coherence_device> o [[texture(1)]]) {
    t.fence();
    o.write(load(t), uint2(0));
}
