// EXPECT: error repeats [[thread_index_in_threadgroup]]
kernel void k(device uint *o [[buffer(0)]], uint a [[thread_index_in_threadgroup]], uint b [[thread_index_in_threadgroup]]) {
  o[0] = a + b;
}
