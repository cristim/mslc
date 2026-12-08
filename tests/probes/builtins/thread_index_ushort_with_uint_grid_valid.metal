// EXPECT: valid
kernel void k(device uint *o [[buffer(0)]], uint3 g [[thread_position_in_grid]], ushort li [[thread_index_in_threadgroup]]) {
  o[0] = g.x + li;
}
