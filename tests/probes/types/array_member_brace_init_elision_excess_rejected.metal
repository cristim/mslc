// EXPECT: error excess elements in Q initializer
struct Q { int a[2]; int s; };
kernel void k(device int *o [[buffer(0)]]) { Q q{1, 2, 3, 4}; o[0] = q.s; }
