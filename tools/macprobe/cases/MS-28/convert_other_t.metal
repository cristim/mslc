// MS-28: does pixel<half4> = pixel<float4> compile, and the bits //! grid 1; buffer 0 uint 4 1090519039 4278190335; buffer 1 float 8 0.25 0.5 0.75 1
kernel void k(device rgba8unorm<half4> *p [[buffer(0)]], device rgba8unorm<float4> *q [[buffer(1)]]) { p[0] = q[0]; }
