// MS-11 request: dispatch (8,1,1) against required (4,2,1) //! std 4.0; grid 8 8; buffer 0 uint 8
[[required_threads_per_threadgroup(4, 2, 1)]] kernel void k(device uint *o [[buffer(0)]], uint g [[thread_position_in_grid]]) { o[g] = g + 1; }
