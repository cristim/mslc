// MS-28: sizeof and alignof of the 16 pixel data types, in the order of table 2.6 //! grid 1; buffer 0 uint 32 0
kernel void k(device uint *o [[buffer(0)]]) {
    o[0] = sizeof(r8unorm<half>); o[1] = alignof(r8unorm<half>);
    o[2] = sizeof(r8snorm<half>); o[3] = alignof(r8snorm<half>);
    o[4] = sizeof(r16unorm<float>); o[5] = alignof(r16unorm<float>);
    o[6] = sizeof(r16snorm<float>); o[7] = alignof(r16snorm<float>);
    o[8] = sizeof(rg8unorm<half2>); o[9] = alignof(rg8unorm<half2>);
    o[10] = sizeof(rg8snorm<half2>); o[11] = alignof(rg8snorm<half2>);
    o[12] = sizeof(rg16unorm<float2>); o[13] = alignof(rg16unorm<float2>);
    o[14] = sizeof(rg16snorm<float2>); o[15] = alignof(rg16snorm<float2>);
    o[16] = sizeof(rgba8unorm<half4>); o[17] = alignof(rgba8unorm<half4>);
    o[18] = sizeof(srgba8unorm<half4>); o[19] = alignof(srgba8unorm<half4>);
    o[20] = sizeof(rgba8snorm<half4>); o[21] = alignof(rgba8snorm<half4>);
    o[22] = sizeof(rgba16unorm<float4>); o[23] = alignof(rgba16unorm<float4>);
    o[24] = sizeof(rgba16snorm<float4>); o[25] = alignof(rgba16snorm<float4>);
    o[26] = sizeof(rgb10a2<half4>); o[27] = alignof(rgb10a2<half4>);
    o[28] = sizeof(rg11b10f<half3>); o[29] = alignof(rg11b10f<half3>);
    o[30] = sizeof(rgb9e5<half3>); o[31] = alignof(rgb9e5<half3>);
}
