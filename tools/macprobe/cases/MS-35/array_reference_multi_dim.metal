// MS-37: is a constant uint (&a)[2][3] buffer parameter accepted, and what is sizeof //! grid 1; buffer 0 uint 2 0; buffer 1 uint 6 1 2 3 4 5 6
kernel void k(device uint *o [[buffer(0)]], constant uint (&a)[2][3] [[buffer(1)]]) { o[0] = a[1][2]; o[1] = sizeof(a); }
