// EXPECT: error atomic_thread_fence returns void
kernel void k(device float* o [[buffer(0)]]) {
  float v = atomic_thread_fence(mem_flags::mem_device, memory_order_seq_cst);
  o[0] = v;
}
