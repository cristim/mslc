// EXPECT: valid
// Unlike a barrier, a fence has no stage restriction.
// DISASM: OpMemoryBarrier %uint_1 %uint_72
struct In { float4 p [[position]]; };
fragment float4 f(In in [[stage_in]]) {
  atomic_thread_fence(mem_flags::mem_device, memory_order_seq_cst, thread_scope_device);
  return in.p;
}
