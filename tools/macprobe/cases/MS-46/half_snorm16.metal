// MS-46: half_snorm16, inputs where rounding rules differ //! grid 2; buffer 0 uint 2 0
constant ushort t[2] = { 0x3801, 0x3802 };
kernel void k(device uint *o [[buffer(0)]], uint g [[thread_position_in_grid]]) { half x = as_type<half>(t[g]); o[g] = pack_half_to_snorm2x16(half2(x, -x)); }
