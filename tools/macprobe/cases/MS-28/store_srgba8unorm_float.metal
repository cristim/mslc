// MS-28: bits of a store to srgba8unorm<float4>; element i, channel c takes input (i + c) % 21 //! grid 1; buffer 0 uint 42 0; buffer 1 uint 21 0 2147483648 1065353216 3212836864 1073741824 3221225472 2143289344 4290772992 2139095040 4286578688 1056964608 989888641 3137372289 1002488001 3149971649 1008771233 3156254881 994913820 981668463 1045220557 998277249
kernel void k(device uint *o [[buffer(0)]], device const uint *in [[buffer(1)]]) {
    device srgba8unorm<float4> *p = (device srgba8unorm<float4> *)o;
    for (uint i = 0; i < 21; ++i) { p[i] = float4(float(as_type<float>(in[(i + 0) % 21])), float(as_type<float>(in[(i + 1) % 21])), float(as_type<float>(in[(i + 2) % 21])), float(as_type<float>(in[(i + 3) % 21]))); }
}
