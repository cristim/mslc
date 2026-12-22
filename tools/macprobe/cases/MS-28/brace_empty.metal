// MS-28: does {} initialize a pixel local, and its bits //! grid 1; buffer 0 uint 4 1090519039 4278190335; buffer 1 float 8 0.25 0.5 0.75 1
kernel void k(device rgba8unorm<half4> *p [[buffer(0)]], device float4 *o [[buffer(1)]]) {
    rgba8unorm<half4> x = {}; p[0] = x;
}
