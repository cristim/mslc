// MS-28: value of a load of rgb9e5<float3> (printed as float bits, 4 per element) //! grid 1; buffer 0 uint 11 0 4294967295 2147483904 1 262656 4160749569 511 2013527552 3221225473 305419896; buffer 1 uint 40 0
kernel void k(device const uint *in [[buffer(0)]], device uint4 *o [[buffer(1)]]) {
    for (uint i = 0; i < 10; ++i) {
        float3 v = *(device const rgb9e5<float3> *)(in + i);
        o[i] = as_type<uint4>(float4(float3(v), 0));
    }
}
