// EXPECT: error which has to be a scalar when the function's other position
kernel void k(device uint *o [[buffer(0)]], uint a [[thread_position_in_grid]], uint3 b [[threadgroup_position_in_grid]]) {
  o[0] = a + b.x;
}
