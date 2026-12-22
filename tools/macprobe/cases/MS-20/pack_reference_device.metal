// MS-20: pack reference device //! grid 1; buffer 0 uint 4 0
template <typename... T> void inc(device T &... x) { ((x += 1), ...); }
kernel void k(device uint *o [[buffer(0)]], uint g [[thread_position_in_grid]]) { inc(o[0], o[2]); }
