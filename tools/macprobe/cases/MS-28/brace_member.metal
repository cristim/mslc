// MS-28: does a braced struct list fill a pixel member from half4, and its bits //! grid 1; buffer 0 uint 4 1090519039 4278190335; buffer 1 float 8 0.25 0.5 0.75 1
struct S { rgba8unorm<half4> a; };
kernel void k(device rgba8unorm<half4> *p [[buffer(0)]], device float4 *o [[buffer(1)]]) {
    S s = {half4(o[0])}; p[0] = s.a;
}
