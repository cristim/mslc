// EXPECT: error takes memory_order_relaxed or memory_order_seq_cst
// Apple 3.2 declares no memory_order_acquire.
kernel void k(device float* o [[buffer(0)]]) {
  atomic_thread_fence(mem_flags::mem_device, memory_order_acquire);
}
