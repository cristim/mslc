// MS-20: lambda mutable //! grid 1; buffer 0 uint 4 0
kernel void k(device uint *o [[buffer(0)]], uint g [[thread_position_in_grid]]) { uint c = 3; auto f = [c]() mutable { return ++c; }; o[0] = f(); o[1] = f(); o[2] = c; }
