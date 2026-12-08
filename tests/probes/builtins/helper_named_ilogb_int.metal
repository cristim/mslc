// EXPECT: valid
// Apple accepts this helper beside the library's overloads: none of them matches its parameters.
int ilogb(int a) { return a + 1; }
kernel void k(device uint* o [[buffer(0)]], uint t [[thread_position_in_grid]]) { o[t] = ilogb(7); }
