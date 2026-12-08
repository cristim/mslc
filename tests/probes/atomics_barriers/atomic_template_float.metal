// EXPECT: valid
// DISASM: OpAtomicFAddEXT
kernel void k(device atomic<float> *a [[buffer(0)]]) {
  atomic_fetch_add_explicit(a, 1.0f, memory_order_relaxed);
}
