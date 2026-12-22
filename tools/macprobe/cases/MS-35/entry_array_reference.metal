// MS-36: reflection of an entry point's constant uint (&a)[4]: dataSize, alignment, pointer or array //! grid 1; buffer 0 uint 2 0; buffer 1 uint 4 1 2 3 4
kernel void k(device uint *o [[buffer(0)]], constant uint (&a)[4] [[buffer(1)]]) { o[0] = a[2]; o[1] = sizeof(a); }
