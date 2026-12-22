// MS-28: value of a load of rgb10a2<float4> (printed as float bits, 4 per element) //! grid 1; buffer 0 uint 11 0 4294967295 1023 1047552 1072693248 3221225472 1073741824 1 537395712 305419896; buffer 1 uint 40 0
kernel void k(device const uint *in [[buffer(0)]], device uint4 *o [[buffer(1)]]) {
    for (uint i = 0; i < 10; ++i) {
        float4 v = *(device const rgb10a2<float4> *)(in + i);
        o[i] = as_type<uint4>(float4(v));
    }
}
