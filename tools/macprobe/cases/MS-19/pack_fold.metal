// MS-19: parameter pack with a fold //! grid 1; buffer 0 uint 4
template <typename... T> uint sum(T... a) { return (uint(a) + ...); } kernel void k(device uint *o [[buffer(0)]], constant uint *c [[buffer(1)]], uint g [[thread_position_in_grid]]) { o[0] = sum(1, 2u, 3.0f); }
