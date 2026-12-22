// MS-20: pack class template //! grid 1; buffer 0 uint 4 0
template <typename... T> struct Count { static constexpr constant uint n = sizeof...(T); };
kernel void k(device uint *o [[buffer(0)]], uint g [[thread_position_in_grid]]) { o[0] = Count<int, float, uint>::n; }
