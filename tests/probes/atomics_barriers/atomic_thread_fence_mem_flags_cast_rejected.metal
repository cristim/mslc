// EXPECT: error written inline at the call
kernel void k(device float* o [[buffer(0)]]) {
  atomic_thread_fence(mem_flags(mem_flags::mem_device), memory_order_seq_cst);
}
