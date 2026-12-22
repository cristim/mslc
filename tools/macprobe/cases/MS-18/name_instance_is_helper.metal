// MS-18: instance with the host name of a helper //! names h
uint h(uint x) { return x; } template <typename T> kernel void t(device T *o [[buffer(0)]]) { o[0] = T(h(1)); } template [[host_name("h")]] kernel void t<uint>(device uint *);
