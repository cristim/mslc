// MS-27: what T and auto are from a coherent element and pointer //! std 3.2; grid 1; buffer 0 uint 4 0
template <typename T> uint f(device T *p) { return is_same_v<T, coherent uint> ? 3 : is_same_v<T, uint> ? 1 : 2; }
kernel void k(coherent device uint *a [[buffer(0)]]) { a[0] = f(a); }
