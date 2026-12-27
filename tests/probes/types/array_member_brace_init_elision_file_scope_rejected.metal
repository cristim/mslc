// EXPECT: error brace elision into the array member a of the constant struct Q
struct Q { int a[2]; int s; };
constant Q q = {1, 2};
kernel void k(device int *o [[buffer(0)]]) { Q r = q; o[0] = r.a[1] + r.s; }
