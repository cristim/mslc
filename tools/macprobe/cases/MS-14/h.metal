// MS-14 request: kernel h, vec against packed_vec //! grid 1; buffer 0 int 2; buffer 1 float 3 1 2 3
template <typename T, int N> int f(vec<T, N> v) { return 1; } template <typename T, int N> int f(packed_vec<T, N> v) { return 2; } template <typename T, int N> int g(vec<T, N> v) { return N; } kernel void h(device int* o [[buffer(0)]]) { packed_vec<bool, 2> v(true); o[0] = v.x; }
