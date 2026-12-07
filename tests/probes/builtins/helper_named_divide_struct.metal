// EXPECT: valid
// Apple accepts this helper beside the library's overloads: none of them matches its parameters.
struct S { float v; };
float divide(S a, S b) { return a.v / b.v; }
kernel void k(device uint* o [[buffer(0)]], uint t [[thread_position_in_grid]]) { S x; x.v = 4.0; S y; y.v = 2.0; o[t] = uint(divide(x, y)); }
