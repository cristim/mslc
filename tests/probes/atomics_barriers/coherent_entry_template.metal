// EXPECT: valid
// An entry-point template deduces T through a coherent pointer parameter.
template <typename T> kernel void k(coherent device T *a [[buffer(0)]], device T *b [[buffer(1)]]) { a[0] = b[0]; } template [[host_name("kk")]] kernel void k(coherent device uint *a [[buffer(0)]], device uint *b [[buffer(1)]]);
