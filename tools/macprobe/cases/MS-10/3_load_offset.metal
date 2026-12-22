// MS-10 request: texture atomics outside the texture //! grid 1; buffer 0 uint 4; texture 0 2d r32uint 4 4 1 1 iota; dump 0
kernel void k(texture2d<uint, access::read_write> t [[texture(0)]], device uint *o [[buffer(0)]]) { uint4 r = t.atomic_load(int2(-1, 1), int2(0, 0)); o[0]=r.x; o[1]=r.y; o[2]=r.z; o[3]=r.w; }
