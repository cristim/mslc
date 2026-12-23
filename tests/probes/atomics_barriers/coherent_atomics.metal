// EXPECT: valid
// Atomics keep their own scope beside coherent device memory.
kernel void k(coherent device atomic_uint *a [[buffer(0)]], threadgroup atomic_uint *t [[threadgroup(0)]], coherent device uint *d [[buffer(1)]]) { d[0] = 1; atomic_thread_fence(mem_flags::mem_device, memory_order_seq_cst); atomic_store_explicit(a, 1, memory_order_relaxed); atomic_fetch_add_explicit(t, 1, memory_order_relaxed); uint e = 0; atomic_compare_exchange_weak_explicit(a, &e, 2, memory_order_relaxed, memory_order_relaxed); d[1] = atomic_load_explicit(a, memory_order_relaxed); }
// DISASM: OpCapability VulkanMemoryModelDeviceScope
// DISASM-MATCH: OpAtomicStore %[0-9A-Za-z_]+ %uint_1[_0-9]* %uint_0
// DISASM-MATCH: OpAtomicIAdd %uint %[0-9A-Za-z_]+ %uint_2[_0-9]* %uint_0
