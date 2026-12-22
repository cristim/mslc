// MS-42: a reference to an array with the attribute after its name //! grid 1; buffer 0 uint 4 0; buffer 1 uint 4 5 6 7 8
kernel void k(device uint *o [[buffer(0)]], constant uint (&a [[buffer(1)]])[4]) { o[0] = a[2]; o[1] = sizeof(a); }
