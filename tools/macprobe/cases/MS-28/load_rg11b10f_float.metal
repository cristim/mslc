// MS-28: value of a load of rg11b10f<float3> (printed as float bits, 4 per element) //! grid 1; buffer 0 uint 14 0 4294967295 960 1966080 2013265920 1984 1985 4065280 1 4164945921 1983 4156555264 305419896; buffer 1 uint 52 0
kernel void k(device const uint *in [[buffer(0)]], device uint4 *o [[buffer(1)]]) {
    for (uint i = 0; i < 13; ++i) {
        float3 v = *(device const rg11b10f<float3> *)(in + i);
        o[i] = as_type<uint4>(float4(float3(v), 0));
    }
}
