// EXPECT: error field "a" is not at position 1, it is at 0
//
// A designator that names a real field at another place is refused, since folding it in place would
// write the wrong field.
struct S { float a; int b; };

constant S g = {1.0f, .a = 2};

kernel void k(device float* out [[buffer(0)]]) { out[0] = g.a; }
