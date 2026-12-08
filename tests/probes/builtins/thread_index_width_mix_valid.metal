// EXPECT: valid
// Apple takes a uint index beside ushort positions, a ushort index beside a uint grid position, and equal types.
kernel void k(device uint *o [[buffer(0)]], ushort3 t [[thread_position_in_threadgroup]], uint li [[thread_index_in_threadgroup]],
    uint3 g [[thread_position_in_grid]]) {
  o[0] = t.x + li + g.x;
}
