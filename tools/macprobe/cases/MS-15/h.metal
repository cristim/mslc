// MS-15 request: unpack_snorm10a2_to_half bits //! grid 3; buffer 0 half 12; buffer 1 uint 3 146 524 0x0007FC92
kernel void h(device half4* o [[buffer(0)]], constant uint* w [[buffer(1)]], uint g [[thread_position_in_grid]]) { o[g] = unpack_snorm10a2_to_half(w[g]); }
