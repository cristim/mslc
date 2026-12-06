// EXPECT: error atomic_thread_fence takes the mem_flags
kernel void k(device float* o [[buffer(0)]]) {
  atomic_thread_fence(mem_flags::mem_device);
}
