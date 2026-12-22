// MS-46: half_unorm16, inputs where rounding rules differ //! grid 4; buffer 0 uint 4 0
constant ushort t[4] = { 0x3801, 0x3802, 0x3803, 0x3804 };
kernel void k(device uint *o [[buffer(0)]], uint g [[thread_position_in_grid]]) { half x = as_type<half>(t[g]); o[g] = pack_half_to_unorm2x16(half2(x, x)); }
