// MS-42: coherent on a local value and a sampler //! std 3.2; grid 1; buffer 0 uint 4 0
kernel void k(device uint *o [[buffer(0)]]) { coherent uint x = 3; o[0] = x; }
