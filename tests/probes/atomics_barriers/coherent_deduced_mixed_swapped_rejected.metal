// EXPECT: error no matching function
// T cannot be both uint and coherent uint, in either order.
template <typename T> void f(device T *p, device T *q) { p[0] = q[0]; } kernel void k(coherent device uint *a [[buffer(0)]], device uint *b [[buffer(1)]]) { f(b, a); }
