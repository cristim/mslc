// MS-25: coherent, template deduction //! std 3.2
template <typename T> uint f(device T *p) { return is_same_v<T, uint> ? 1 : 2; } kernel void k(coherent device uint *a [[buffer(0)]]) { a[0] = f(a); }
