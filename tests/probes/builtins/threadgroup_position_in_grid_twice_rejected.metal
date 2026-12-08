// EXPECT: error repeats [[threadgroup_position_in_grid]]
kernel void k(device uint *o [[buffer(0)]], uint3 a [[threadgroup_position_in_grid]], uint b [[threadgroup_position_in_grid]]) {
  o[0] = a.x + b;
}
