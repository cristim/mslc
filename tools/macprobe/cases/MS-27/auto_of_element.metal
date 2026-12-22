// MS-27: auto and T by value from a coherent element //! std 3.2; grid 1; buffer 0 uint 4 0
template <typename T> uint f(T x) { return is_same_v<T, uint> ? 1 : 2; }
kernel void k(coherent device uint *a [[buffer(0)]]) { auto x = a[1]; a[0] = f(a[1]); a[2] = is_same_v<decltype(x), uint> ? 1 : 2; }
