// EXPECT: error which has to have the same element type
// Apple: expecting input declarations with matching types.
kernel void k(device uint *o [[buffer(0)]], uint3 s [[threads_per_threadgroup]], ushort3 t [[thread_position_in_threadgroup]]) {
  o[0] = 1;
}
