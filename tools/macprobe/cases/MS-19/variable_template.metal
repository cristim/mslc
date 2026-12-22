// MS-19: variable template //! grid 1; buffer 0 uint 4
template <typename T> constexpr constant T two = T(2); kernel void k(device uint *o [[buffer(0)]], constant uint *c [[buffer(1)]], uint g [[thread_position_in_grid]]) { o[0] = two<uint>; }
