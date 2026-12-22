// MS-28: bits of a store to rgb9e5<float3>; element i, channel c takes input (i + c) % 23 //! grid 1; buffer 0 uint 46 0; buffer 1 uint 23 0 2147483648 1065353216 3212836864 1073741824 3221225472 2143289344 4290772992 2139095040 4286578688 1056964608 1199538176 1199570944 1900671690 1140834304 1140826112 1065361408 864026624 855638016 868220928 841731191 1120403456 981668463
kernel void k(device uint *o [[buffer(0)]], device const uint *in [[buffer(1)]]) {
    device rgb9e5<float3> *p = (device rgb9e5<float3> *)o;
    for (uint i = 0; i < 23; ++i) { p[i] = float3(float(as_type<float>(in[(i + 0) % 23])), float(as_type<float>(in[(i + 1) % 23])), float(as_type<float>(in[(i + 2) % 23]))); }
}
