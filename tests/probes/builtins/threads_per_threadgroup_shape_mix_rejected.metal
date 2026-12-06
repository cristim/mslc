// EXPECT: error which has to be a scalar when the function's other position
kernel void k(device uint *o [[buffer(0)]], uint3 a [[thread_position_in_grid]], uint b [[threads_per_threadgroup]]) {
  o[0] = a.x + b;
}
