// MS-46: half_unorm5, inputs where rounding rules differ //! grid 14; buffer 0 uint 14 0
constant ushort t[14] = { 0x31ad, 0x32b6, 0x34e7, 0x35ef, 0x3674, 0x377c, 0x3884, 0x3908, 0x398c, 0x3a10, 0x3a53, 0x3ad7, 0x3b5b, 0x3bdf };
kernel void k(device uint *o [[buffer(0)]], uint g [[thread_position_in_grid]]) { half x = as_type<half>(t[g]); o[g] = pack_half_to_unorm565(half3(x, 0, x)); }
