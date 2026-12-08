// EXPECT: error takes a thread_scope enumerator
kernel void k(device float* o [[buffer(0)]]) {
  atomic_thread_fence(mem_flags::mem_device, memory_order_seq_cst, 2);
}
