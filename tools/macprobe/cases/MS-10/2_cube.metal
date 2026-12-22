// MS-10 request: texture atomics on a cube //! grid 1; texture 0 cube r32uint 4 4 1 1 zero; dump 0
kernel void k(texturecube<uint, access::read_write> t [[texture(0)]]) { for (uint f = 0; f < 6; f++) { t.atomic_fetch_add(uint2(1, 2), f, f + 1); } }
