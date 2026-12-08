// EXPECT: valid
// Apple accepts this helper beside the library's overloads: none of them matches its parameters.
int divide(int a, int b) { return a / b; }
kernel void k(device uint* o [[buffer(0)]], uint t [[thread_position_in_grid]]) { o[t] = divide(7, 2); }
