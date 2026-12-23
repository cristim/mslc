// EXPECT: error takes the mem_flags, and optionally a memory_order and then a thread_scope
kernel void k(device float* o [[buffer(0)]], uint t [[thread_position_in_grid]]) {
  threadgroup_barrier();
}
