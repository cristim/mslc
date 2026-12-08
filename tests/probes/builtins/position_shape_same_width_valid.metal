// EXPECT: valid
// All vectors of one width, and a scalar index and simdgroup attributes beside them, are Apple-valid.
kernel void k(device uint *o [[buffer(0)]], uint3 a [[thread_position_in_grid]], ushort3 b [[thread_position_in_threadgroup]],
    ushort3 c [[threads_per_threadgroup]], uint3 d [[threadgroups_per_grid]], uint3 e [[threadgroup_position_in_grid]],
    uint li [[thread_index_in_threadgroup]], ushort lane [[thread_index_in_simdgroup]]) {
  o[0] = a.x + b.x + c.x + d.x + e.x + li + lane;
}
