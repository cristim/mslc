// MS-28: bits of a store to rg11b10f<float3>; element i, channel c takes input (i + c) % 28 //! grid 1; buffer 0 uint 56 0; buffer 1 uint 28 0 2147483648 1065353216 3212836864 1073741824 3221225472 2143289344 4290772992 2139095040 4286578688 1056964608 1065418752 1065549824 1065484288 1065746432 1199308800 1199439872 1199505408 1199570688 1199570944 1900671690 947912704 897581056 889192448 901775360 905969664 901775360 1065320448
kernel void k(device uint *o [[buffer(0)]], device const uint *in [[buffer(1)]]) {
    device rg11b10f<float3> *p = (device rg11b10f<float3> *)o;
    for (uint i = 0; i < 28; ++i) { p[i] = float3(float(as_type<float>(in[(i + 0) % 28])), float(as_type<float>(in[(i + 1) % 28])), float(as_type<float>(in[(i + 2) % 28]))); }
}
