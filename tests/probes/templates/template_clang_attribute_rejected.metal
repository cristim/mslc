// EXPECT: error an attribute in the declaration of function template "f" is not lowered yet
template<typename T>
[[clang::noduplicate]] T f(T x) { return x; }
kernel void k(device float* out [[buffer(0)]]) { out[0] = f(out[1]); }
