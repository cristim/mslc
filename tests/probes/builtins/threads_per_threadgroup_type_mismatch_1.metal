// EXPECT: error which has to have the same element type
// Apple: expecting input declarations with matching types.
kernel void k(device uint *o [[buffer(0)]], ushort t [[thread_position_in_threadgroup]], uint s [[threads_per_threadgroup]]) {
  o[0] = 1;
}
