// EXPECT: error which has to be a scalar when the function's other position
kernel void k(device uint *o [[buffer(0)]], uint2 a [[thread_position_in_grid]], uint3 b [[thread_position_in_threadgroup]]) {
  o[0] = a.x + b.x;
}
