// MS-11 request: two instantiations //! names t t<int> t<float>
template <typename T> kernel void t(device T *o [[buffer(0)]]) { o[0] = T(1); } template kernel void t<int>(device int *); template kernel void t<float>(device float *);
