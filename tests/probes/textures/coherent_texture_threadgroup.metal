// EXPECT: valid
// memory_coherence_threadgroup is the default, so the module keeps the GLSL450 memory model.
// DISASM: OpMemoryModel PhysicalStorageBuffer64 GLSL450
kernel void k(texture2d<float, access::read_write, memory_coherence_threadgroup> t [[texture(0)]]) {
    t.write(t.read(uint2(0)), uint2(1));
}
