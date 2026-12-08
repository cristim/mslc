// EXPECT: valid
// Apple accepts this helper beside the library's overloads: none of them matches its parameters.
float divide(float a, float b) { return a / b; }
kernel void k(device uint* o [[buffer(0)]], uint t [[thread_position_in_grid]]) { o[t] = uint(::divide(4.0f, 2.0f)); }
