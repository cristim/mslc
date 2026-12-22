// MS-01 request: texture1d mip levels //! grid 32; buffer 0 uint 32; buffer 1 float 32 nan inf -inf 1e30 -1e30 -1 -1.5 2147483648 4294967296 300 -300 70000 1.5 2.5 0 -0; texture 0 1d rgba8unorm 8 1 1 1 zero
kernel void k(device uint*o [[buffer(0)]], const device float*a [[buffer(1)]], uint g [[thread_position_in_grid]], texture1d<float> t [[texture(0)]]) { o[g]=t.get_num_mip_levels(); }
