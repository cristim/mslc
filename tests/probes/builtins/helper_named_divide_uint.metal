// EXPECT: valid
// Apple accepts this helper beside the library's overloads: none of them matches its parameters.
uint divide(uint a, uint b) { return a / b; }
kernel void k(device uint* o [[buffer(0)]], uint t [[thread_position_in_grid]]) { o[t] = divide(7u, 2u); }
