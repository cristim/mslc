// EXPECT: valid
// The qualifier written only in a template's body still selects the memory model for the module.
// DISASM: OpMemoryModel PhysicalStorageBuffer64 Vulkan
// DISASM-NO-MATCH: Aligned [0-9]
template <typename T> void first(device T *a) {
    coherent device T *p = (coherent device T *)a;
    p[0] = 1;
}
kernel void k(device uint *a [[buffer(0)]]) {
    first(a);
}
