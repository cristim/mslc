// MS-28: a pixel type in threadgroup memory //! grid 1; buffer 0 uint 4 0; buffer 1 float 4 0.25 0.5 0.75 1
kernel void k(device uint *o [[buffer(0)]], device const float4 *in [[buffer(1)]]) {
    threadgroup rgba8unorm<half4> t[1]; t[0] = half4(in[0]); threadgroup_barrier(mem_flags::mem_threadgroup); o[0] = *(threadgroup uint *)t; }
