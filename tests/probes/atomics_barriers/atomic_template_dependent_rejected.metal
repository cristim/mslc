// EXPECT: error a template parameter as T is not supported yet
template <typename T>
void f(device atomic<T> *a) {}
kernel void k(device atomic<uint> *a [[buffer(0)]]) { f(a); }
