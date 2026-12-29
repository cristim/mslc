// EXPECT: valid
// Explicit kernel imageblocks use workgroup memory. Object data has no kernel counterpart.
// DISASM: OpControlBarrier %uint_2 %uint_2_0 %uint_264
kernel void k(device float* o [[buffer(0)]], uint t [[thread_position_in_grid]]) {
  threadgroup_barrier(mem_flags::mem_threadgroup_imageblock | mem_flags::mem_object_data);
  o[t] = 1.0;
}
