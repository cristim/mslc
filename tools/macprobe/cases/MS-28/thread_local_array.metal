// MS-28: a thread array of pixels initialized from half4 values //! grid 1; buffer 0 uint 4 1090519039 4278190335; buffer 1 float 8 0.25 0.5 0.75 1
kernel void k(device rgba8unorm<half4> *p [[buffer(0)]], device float4 *o [[buffer(1)]]) {
    rgba8unorm<half4> a[2] = {half4(1.0h), half4(o[0])}; p[0] = a[1];
}
