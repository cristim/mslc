// EXPECT: error repeats [[thread_position_in_grid]]
kernel void k(device uint *o [[buffer(0)]], uint a [[thread_position_in_grid]], uint b [[thread_position_in_grid]]) {
  o[0] = a + b;
}
