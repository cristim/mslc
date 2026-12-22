// MS-28: value of a load of r8snorm<float> (printed as float bits, 4 per element) //! grid 1; buffer 0 uint 11 0 4294967295 2139062143 2155905152 2172748161 16843009 50217152 4278222720 168496141 926431552; buffer 1 uint 40 0
kernel void k(device const uint *in [[buffer(0)]], device uint4 *o [[buffer(1)]]) {
    for (uint i = 0; i < 10; ++i) {
        float v = *(device const r8snorm<float> *)(in + i);
        o[i] = as_type<uint4>(float4(float(v), 0, 0, 0));
    }
}
