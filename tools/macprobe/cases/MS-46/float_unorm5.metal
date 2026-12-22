// MS-46: float_unorm5, inputs where rounding rules differ //! grid 23; buffer 0 uint 23 0
constant uint t[23] = { 0x3d46318cu, 0x3de739ceu, 0x3e35ad6bu, 0x3e77bdefu, 0x3e8c6319u, 0x3ead6b5bu, 0x3ece739du, 0x3eef7bdfu, 0x3f084211u, 0x3f108421u, 0x3f18c632u, 0x3f210842u, 0x3f294a53u, 0x3f318c63u, 0x3f39ce74u, 0x3f421084u, 0x3f4a5295u, 0x3f5294a5u, 0x3f5ad6b6u, 0x3f6318c6u, 0x3f6b5ad7u, 0x3f739ce7u, 0x3f7bdef8u };
kernel void k(device uint *o [[buffer(0)]], uint g [[thread_position_in_grid]]) { float x = as_type<float>(t[g]); o[g] = pack_float_to_unorm565(float3(x, 0, x)); }
