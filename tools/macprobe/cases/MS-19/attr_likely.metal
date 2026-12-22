// MS-19: [[likely]] //! grid 1; buffer 0 uint 4
kernel void k(device uint *o [[buffer(0)]], constant uint *c [[buffer(1)]], uint g [[thread_position_in_grid]]) { if (g < 1) [[likely]] { o[0] = 1; } else [[unlikely]] { o[0] = 2; } }
