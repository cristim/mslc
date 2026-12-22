// MS-28: do the bits of p[0] = p[1] stay as stored (snorm -128 becomes -127 if converted) //! grid 1; buffer 0 uint 4 1090519039 4278190335; buffer 1 float 8 0.25 0.5 0.75 1
kernel void k(device rgba8unorm<half4> *p [[buffer(0)]], device float4 *o [[buffer(1)]]) {
    device rgba8snorm<half4> *s = (device rgba8snorm<half4> *)p; s[1] = *(device rgba8snorm<half4> *)o; rgba8snorm<half4> x = s[1]; s[0] = x;
}
