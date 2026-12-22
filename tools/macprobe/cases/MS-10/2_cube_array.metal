// MS-10 request: texture atomics on a cubearray //! grid 1; texture 0 cubearray r32uint 4 4 2 1 zero; dump 0
kernel void k(texturecube_array<uint, access::read_write> t [[texture(0)]]) { for (uint f = 0; f < 6; f++) { for (uint e = 0; e < 2; e++) t.atomic_fetch_add(uint2(1, 2), f, e, f + 6 * e + 1); } }
