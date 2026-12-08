// EXPECT: error which has to be a uint when thread_position_in_threadgroup is a uint
kernel void k(device uint *o [[buffer(0)]], uint3 t [[thread_position_in_threadgroup]], ushort li [[thread_index_in_threadgroup]]) {
  o[0] = t.x + li;
}
