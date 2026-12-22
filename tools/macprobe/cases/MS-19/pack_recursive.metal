// MS-19: recursive parameter pack //! grid 1; buffer 0 uint 4
uint sum() { return 0; } template <typename T, typename... R> uint sum(T t, R... a) { return uint(t) + sum(a...); } kernel void k(device uint *o [[buffer(0)]], constant uint *c [[buffer(1)]], uint g [[thread_position_in_grid]]) { o[0] = sum(1, 2u, 3.0f); }
