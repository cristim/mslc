// MS-11 request: name of an instantiation //! names t t<int>
template <typename T> kernel void t(device T *o [[buffer(0)]]) { o[0] = T(1); } template kernel void t<int>(device int *);
