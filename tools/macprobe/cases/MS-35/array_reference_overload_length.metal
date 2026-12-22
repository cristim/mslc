// MS-38: do two helpers differing only in the referenced array's length overload //! grid 1; buffer 0 uint 1 0
static uint h(thread uint (&a)[2]) { return 2; } static uint h(thread uint (&a)[3]) { return 3; } kernel void k(device uint *o [[buffer(0)]]) { uint x[3] = {0, 0, 0}; o[0] = h(x); }
