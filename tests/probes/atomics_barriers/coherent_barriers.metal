// EXPECT: valid
// MSL 3.2 spec 4.8 and 6.9: in a module with coherent device memory an acquire-release barrier or fence also
// makes memory available and visible, and threadgroup accesses are non-private so that it covers them.
// DISASM: OpMemoryModel PhysicalStorageBuffer64 Vulkan
// DISASM-MATCH: OpControlBarrier %uint_2[_0-9]* %uint_1[_0-9]* %uint_24904
// DISASM-MATCH: OpMemoryBarrier %uint_1[_0-9]* %uint_24648
// DISASM-MATCH: OpStore %[0-9A-Za-z_]+ %[0-9A-Za-z_]+ NonPrivatePointer
// DISASM-MATCH: OpLoad %uint %[0-9A-Za-z_]+ NonPrivatePointer
// DISASM-NO-MATCH: Aligned [0-9]
kernel void k(device coherent uint *a [[buffer(0)]], device atomic_uint *n [[buffer(1)]],
    threadgroup uint *t [[threadgroup(0)]], uint i [[thread_position_in_threadgroup]]) {
    t[i] = a[i];
    threadgroup_barrier(mem_flags::mem_device_and_threadgroup);
    atomic_thread_fence(mem_flags::mem_device, memory_order_seq_cst);
    a[i] = t[0] + atomic_fetch_add_explicit(n, 1, memory_order_relaxed);
}
