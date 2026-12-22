// MS-28: does a pixel bind to const half4 thread & //! grid 1; buffer 0 uint 4 1090519039 4278190335; buffer 1 float 8 0.25 0.5 0.75 1
half4 f(thread const half4 &v) { return v; }
kernel void k(device rgba8unorm<half4> *p [[buffer(0)]], device float4 *o [[buffer(1)]]) {
    o[1] = float4(f(p[0]));
}
