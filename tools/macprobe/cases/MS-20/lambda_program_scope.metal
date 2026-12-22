// MS-20: lambda program scope //! grid 1; buffer 0 uint 4 0
constant auto sq = [](uint v) { return v * v; };
kernel void k(device uint *o [[buffer(0)]], uint g [[thread_position_in_grid]]) { o[0] = sq(5); }
