// MS-42: coherent(device) on a sampled texture parameter //! std 3.2; grid 1; buffer 0 uint 4 0
kernel void k(device uint *o [[buffer(0)]], coherent(device) texture2d<uint> t [[texture(0)]]) { o[0] = t.read(uint2(0)).x; }
