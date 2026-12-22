// MS-28: does rgba8unorm<half4>(half4) compile //! grid 1; buffer 0 uint 4 1090519039 4278190335; buffer 1 float 8 0.25 0.5 0.75 1
kernel void k(device rgba8unorm<half4> *p [[buffer(0)]], device float4 *o [[buffer(1)]]) {
    p[0] = rgba8unorm<half4>(half4(o[0]));
}
