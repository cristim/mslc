// EXPECT: valid
// MSL 3.2 spec 4.8: a coherent device buffer. mslc declares the Vulkan memory model for the module and makes
// every device load and store available or visible at Device scope, the ones of other buffers too.
// DISASM: OpCapability VulkanMemoryModel
// DISASM: OpCapability VulkanMemoryModelDeviceScope
// DISASM: OpMemoryModel PhysicalStorageBuffer64 Vulkan
// DISASM-MATCH: OpLoad %uint %[0-9A-Za-z_]+ Aligned[|]MakePointerVisible[|]NonPrivatePointer 4 %uint_1[_0-9]*
// DISASM-MATCH: OpStore %[0-9A-Za-z_]+ %[0-9A-Za-z_]+ Aligned[|]MakePointerAvailable[|]NonPrivatePointer 4 %uint_1[_0-9]*
// DISASM-NO-MATCH: Aligned [0-9]
kernel void k(coherent device uint *a [[buffer(0)]], device uint *b [[buffer(1)]],
    constant uint *c [[buffer(2)]]) {
    b[0] = a[0] + c[0];
}
