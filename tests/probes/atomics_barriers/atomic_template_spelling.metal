// EXPECT: valid
// atomic<int>, atomic<int32_t> are atomic_int; atomic<uint>, atomic<uint32_t> are atomic_uint.
// DISASM: OpAtomicSMax %int
// DISASM: OpAtomicUMax %uint
// DISASM-NOT: OpAtomicSMax %uint
kernel void k(device atomic<int> *a [[buffer(0)]], device atomic<int32_t> *b [[buffer(1)]],
    device atomic<uint> *c [[buffer(2)]], device metal::atomic<uint32_t> *d [[buffer(3)]],
    device uint *o [[buffer(4)]], uint t [[thread_position_in_grid]]) {
  atomic_fetch_max_explicit(a, 1, memory_order_relaxed);
  atomic_fetch_max_explicit(b, 1, memory_order_relaxed);
  atomic_fetch_max_explicit(c, 1u, memory_order_relaxed);
  atomic_fetch_max_explicit(d, 1u, memory_order_relaxed);
  threadgroup atomic<uint> n;
  atomic_store_explicit(&n, 0u, memory_order_relaxed);
  o[t] = atomic_load_explicit(&n, memory_order_relaxed);
}
