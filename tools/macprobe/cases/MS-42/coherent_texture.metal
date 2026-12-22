// MS-42: coherent on a texture parameter //! std 3.2; grid 1; buffer 0 uint 4 0
kernel void k(device uint *o [[buffer(0)]], coherent texture2d<uint, access::read_write> t [[texture(0)]]) { o[0] = t.read(uint2(0)).x; }
