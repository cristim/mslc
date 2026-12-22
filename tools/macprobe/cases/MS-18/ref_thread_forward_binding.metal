// MS-18: thread auto && binding //! grid 4; buffer 0 uint 4; buffer 1 uint 8 1 2 3 4 5 6 7 8
struct P { uint a; uint b; }; kernel void k(device uint *o [[buffer(0)]], device uint *d [[buffer(1)]], uint g [[thread_position_in_grid]]) { P p = { 1, 2 }; thread auto &&[x, y] = p; x = 9; o[g] = p.a; }
