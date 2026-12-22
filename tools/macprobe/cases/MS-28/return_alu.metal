// MS-28: does return pixel compile in a function returning half4 //! grid 1; buffer 0 uint 4 1090519039 4278190335; buffer 1 float 8 0.25 0.5 0.75 1
half4 f(device rgba8unorm<half4> *q) { return q[0]; }
kernel void k(device rgba8unorm<half4> *p [[buffer(0)]], device float4 *o [[buffer(1)]]) {
    o[1] = float4(f(p));
}
