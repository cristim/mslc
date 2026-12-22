// MS-28: a pixel type as a template argument //! grid 1; buffer 0 uint 4 1090519039 4278190335; buffer 1 float 8 0.25 0.5 0.75 1
template <typename T> T f(device T *q) { T x = q[1]; return x; }
kernel void k(device rgba8unorm<half4> *p [[buffer(0)]], device float4 *o [[buffer(1)]]) {
    p[0] = f<rgba8unorm<half4>>(p);
}
