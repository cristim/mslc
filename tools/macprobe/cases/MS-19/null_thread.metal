// MS-19: thread and threadgroup null pointers //! grid 1; buffer 0 uint 4
kernel void k(device uint *o [[buffer(0)]], constant uint *c [[buffer(1)]], uint g [[thread_position_in_grid]]) { uint x = 4; thread uint *p = nullptr; o[0] = p ? 1 : 2; p = &x; o[1] = p ? *p : 2; threadgroup uint t; threadgroup uint *q = nullptr; o[2] = q ? 1 : 2; q = &t; o[3] = q ? 1 : 2; }
