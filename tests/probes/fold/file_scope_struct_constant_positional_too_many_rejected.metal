// EXPECT: error is initialised with 3 values, and it has 2 fields
//
// More values than fields is an error in Apple too; it must not be dropped.
struct S { float a; int b; };

constant S g = {1.0f, 2, 3};

kernel void k(device float* out [[buffer(0)]]) { out[0] = g.a; }
