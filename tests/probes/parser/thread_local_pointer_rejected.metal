// EXPECT: error is not a pointer into an array
// A thread pointer to a scalar local is not lowered (Apple accepts it); a pointer into a local array is.
kernel void thread_local_pointer_rejected(device float *o [[buffer(0)]], uint i [[thread_position_in_grid]]) {
  float x = 1;
  thread float *p = &x;
  o[i] = *p;
}
