// EXPECT: valid
// MSL 3.2 spec 4.8: coherent(threadgroup) is the coherence a device pointer already has.
// DISASM: OpMemoryModel PhysicalStorageBuffer64 GLSL450
kernel void k(coherent(threadgroup) device uint *a [[buffer(0)]]) {
    a[0] = 1;
}
