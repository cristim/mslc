// MS-24: generic lambda, in default argument //! grid 1; buffer 0 uint 4 0
template <typename T> T h(T a, T b = [](T x) { return x + 1; }(3u)) { return a + b; } kernel void k(device uint *o [[buffer(0)]]) { o[0] = h(4u); }
