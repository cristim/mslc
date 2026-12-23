// EXPECT: error has the type S, and mslc lowers scalar and vector function constants only
struct S { int a; };
constant S s [[function_constant(0)]];
kernel void k(device int* out [[buffer(0)]]) { out[0] = 1; }
