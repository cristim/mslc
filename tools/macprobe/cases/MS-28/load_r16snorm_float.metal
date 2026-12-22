// MS-28: value of a load of r16snorm<float> (printed as float bits, 4 per element) //! grid 1; buffer 0 uint 11 0 4294967295 2147450879 2147516416 2147581953 65537 131075 1073774592 305419896 4294868990; buffer 1 uint 40 0
kernel void k(device const uint *in [[buffer(0)]], device uint4 *o [[buffer(1)]]) {
    for (uint i = 0; i < 10; ++i) {
        float v = *(device const r16snorm<float> *)(in + i);
        o[i] = as_type<uint4>(float4(float(v), 0, 0, 0));
    }
}
