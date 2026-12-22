// MS-14 request: kernel a, vec against packed_vec //! grid 1; buffer 0 int 2; buffer 1 float 3 1 2 3
template <typename T, int N> int f(vec<T, N> v) { return 1; } template <typename T, int N> int f(packed_vec<T, N> v) { return 2; } template <typename T, int N> int g(vec<T, N> v) { return N; } kernel void a(device int* o [[buffer(0)]], device packed_float3* p [[buffer(1)]]) { o[0] = f(p[0]); }
