// EXPECT: valid
// DISASM: OpAccessChain %_ptr_Workgroup_int
// DISASM: OpAtomicSMax %int
// DISASM: OpAtomicIAdd %uint
kernel void k(device uint *o [[buffer(0)]], uint t [[thread_index_in_threadgroup]]) {
  threadgroup atomic_int c[4];
  threadgroup atomic_uint d[2];
  atomic_store_explicit(&c[t & 3u], 0, memory_order_relaxed);
  atomic_fetch_max_explicit(&c[t & 3u], int(t), memory_order_relaxed);
  atomic_fetch_add_explicit(&d[t & 1u], 1u, memory_order_relaxed);
  o[t] = uint(atomic_load_explicit(&c[t & 3u], memory_order_relaxed)) + atomic_load_explicit(&d[0], memory_order_relaxed);
}
