// MS-16: structured bindings //! grid 1; buffer 0 uint 4; buffer 1 uint 4 1 2 3 4
struct P { uint x; uint a[2]; }; kernel void k(device uint *o [[buffer(0)]], device P *p [[buffer(1)]]) { auto [x, a] = p[0]; x += 10; a[1] += 20; device auto &[y, b] = p[0]; y += 100; o[0] = x; o[1] = a[1]; o[2] = p[0].x; o[3] = b[1]; }
