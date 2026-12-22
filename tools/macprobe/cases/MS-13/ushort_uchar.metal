// MS-13 request: interleave(s[0], c[0]) //! grid 1; buffer 0 ulong 2; buffer 1 uint 1 3; buffer 2 ushort 1 3; buffer 3 uchar 1 7
kernel void k(device ulong* o [[buffer(0)]], device uint* u [[buffer(1)]], device ushort* s [[buffer(2)]], device uchar* c [[buffer(3)]]) { auto r = interleave(s[0], c[0]); o[0] = r; o[1] = sizeof(r); }
