// MS-28: bits of a store to rgb10a2<float4>; element i, channel c takes input (i + c) % 20 //! grid 1; buffer 0 uint 40 0; buffer 1 uint 20 0 2147483648 1065353216 3212836864 1073741824 3221225472 2143289344 4290772992 2139095040 4286578688 1056964608 973086728 3120570376 985673740 3133157388 991963146 3139446794 1042983595 1056964608 1062557013
kernel void k(device uint *o [[buffer(0)]], device const uint *in [[buffer(1)]]) {
    device rgb10a2<float4> *p = (device rgb10a2<float4> *)o;
    for (uint i = 0; i < 20; ++i) { p[i] = float4(float(as_type<float>(in[(i + 0) % 20])), float(as_type<float>(in[(i + 1) % 20])), float(as_type<float>(in[(i + 2) % 20])), float(as_type<float>(in[(i + 3) % 20]))); }
}
