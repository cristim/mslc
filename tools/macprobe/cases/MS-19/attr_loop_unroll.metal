// MS-19: [[clang::loop_unroll]] //! grid 1; buffer 0 uint 4
kernel void k(device uint *o [[buffer(0)]], constant uint *c [[buffer(1)]], uint g [[thread_position_in_grid]]) { uint s = 0; [[clang::loop_unroll(full)]] for (uint i = 0; i < 4; i++) s += i; o[0] = s; }
