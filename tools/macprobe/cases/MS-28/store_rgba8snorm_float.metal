// MS-28: bits of a store to rgba8snorm<float4>; element i, channel c takes input (i + c) % 17 //! grid 1; buffer 0 uint 34 0; buffer 1 uint 17 0 2147483648 1065353216 3212836864 1073741824 3221225472 2143289344 4290772992 2139095040 4286578688 1056964608 998310404 3145794052 1010926342 3158409990 1017201285 3164684933
kernel void k(device uint *o [[buffer(0)]], device const uint *in [[buffer(1)]]) {
    device rgba8snorm<float4> *p = (device rgba8snorm<float4> *)o;
    for (uint i = 0; i < 17; ++i) { p[i] = float4(float(as_type<float>(in[(i + 0) % 17])), float(as_type<float>(in[(i + 1) % 17])), float(as_type<float>(in[(i + 2) % 17])), float(as_type<float>(in[(i + 3) % 17]))); }
}
