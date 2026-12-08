// EXPECT: valid
// The imageblock and object-data memory classes have no kernel counterpart: Apple accepts the flags and
// the barrier stays an execution barrier with no memory semantics.
// DISASM: OpControlBarrier %uint_2 %uint_2_0 %uint_0_0
kernel void k(device float* o [[buffer(0)]], uint t [[thread_position_in_grid]]) {
  threadgroup_barrier(mem_flags::mem_threadgroup_imageblock | mem_flags::mem_object_data);
  o[t] = 1.0;
}
