// MS-28: bits of a store to rg16unorm<float2>; element i, channel c takes input (i + c) % 17 //! grid 1; buffer 0 uint 34 0; buffer 1 uint 17 0 2147483648 1065353216 3212836864 1073741824 3221225472 2143289344 4290772992 2139095040 4286578688 1056964608 922747008 3070230656 935329984 3082813632 941621408 3089105056
kernel void k(device uint *o [[buffer(0)]], device const uint *in [[buffer(1)]]) {
    device rg16unorm<float2> *p = (device rg16unorm<float2> *)o;
    for (uint i = 0; i < 17; ++i) { p[i] = float2(float(as_type<float>(in[(i + 0) % 17])), float(as_type<float>(in[(i + 1) % 17]))); }
}
