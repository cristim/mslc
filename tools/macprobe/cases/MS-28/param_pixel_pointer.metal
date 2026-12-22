// MS-28: pixel passed by device pointer and thread reference //! grid 1; buffer 0 uint 4 1090519039 4278190335; buffer 1 float 8 0.25 0.5 0.75 1
void f(device rgba8unorm<half4> *q, thread rgba8unorm<half4> &x) { q[0] = x; x = half4(0.5h); }
kernel void k(device rgba8unorm<half4> *p [[buffer(0)]], device float4 *o [[buffer(1)]]) {
    rgba8unorm<half4> x = p[1]; f(p, x); o[1] = float4(half4(x));
}
