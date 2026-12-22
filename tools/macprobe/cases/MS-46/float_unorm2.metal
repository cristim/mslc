// MS-46: float_unorm2, inputs where rounding rules differ //! grid 2; buffer 0 uint 2 0
constant uint t[2] = { 0x3e2aaaabu, 0x3f555556u };
kernel void k(device uint *o [[buffer(0)]], uint g [[thread_position_in_grid]]) { float x = as_type<float>(t[g]); o[g] = pack_float_to_unorm10a2(float4(0, 0, 0, x)); }
