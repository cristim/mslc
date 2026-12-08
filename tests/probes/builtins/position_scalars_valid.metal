// EXPECT: valid
kernel void k(device uint *o [[buffer(0)]], uint a [[thread_position_in_grid]], ushort b [[thread_position_in_threadgroup]],
    ushort c [[threads_per_threadgroup]], uint d [[threadgroups_per_grid]], uint e [[threadgroup_position_in_grid]]) {
  o[0] = a + b + c + d + e;
}
