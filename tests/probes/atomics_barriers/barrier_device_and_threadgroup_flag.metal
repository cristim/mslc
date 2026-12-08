// EXPECT: valid
// mem_device_and_threadgroup is mem_device | mem_threadgroup: Device scope, Uniform and Workgroup memory.
// DISASM: OpControlBarrier %uint_2 %uint_1 %uint_328
// DISASM: OpControlBarrier %uint_3 %uint_3
kernel void k(device float* o [[buffer(0)]], uint t [[thread_position_in_grid]]) {
  threadgroup_barrier(mem_flags::mem_device_and_threadgroup);
  simdgroup_barrier(mem_flags::mem_device_and_threadgroup);
  o[t] = 1.0;
}
