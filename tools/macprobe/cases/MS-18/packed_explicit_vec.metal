// MS-18: packed argument, vec template with explicit arguments //! grid 4; buffer 0 uint 4; buffer 1 uint 8 1 2 3 4 5 6 7 8
template <typename T, int n> T f(vec<T, n> v) { return v[0]; } kernel void k(device uint *o [[buffer(0)]], device uint *d [[buffer(1)]], uint g [[thread_position_in_grid]]) { packed_uint3 p = uint3(g + 5); o[g] = f<uint, 3>(p); }
