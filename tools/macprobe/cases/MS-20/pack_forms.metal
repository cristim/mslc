// MS-20: pack forms //! grid 1; buffer 0 uint 4 0
template <typename... T> uint minus_left(T... x) { return (... - x); }
template <typename... T> uint minus_right(T... x) { return (x - ...); }
template <int... I> uint values() { return ((I * 10) + ... + 1); }
template <typename... T> uint n(T... x) { return sizeof...(x); }
kernel void k(device uint *o [[buffer(0)]], uint g [[thread_position_in_grid]]) { o[0] = minus_left(10u, 3u, 2u); o[1] = minus_right(10u, 3u, 2u); o[2] = values<1, 2, 3>(); o[3] = n() * 10 + n(1, 2.0f); }
