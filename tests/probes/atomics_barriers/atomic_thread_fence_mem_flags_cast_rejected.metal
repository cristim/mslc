// EXPECT: error a cast between mem_flags and another type is not lowered
kernel void k(device float* o [[buffer(0)]]) {
  atomic_thread_fence(mem_flags(1), memory_order_seq_cst);
}
