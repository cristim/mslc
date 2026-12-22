// MS-42: a typedef named coherent //! std 3.1; grid 1; buffer 0 uint 4 0
typedef int coherent; kernel void k(device uint *o [[buffer(0)]]) { coherent c = 3; o[0] = c; }
