// EXPECT: valid
// Apple accepts this helper beside the library's overloads: none of them matches its parameters.
uint pack_float_to_unorm565(uint a) { return a + 1u; }
kernel void k(device uint* o [[buffer(0)]], uint t [[thread_position_in_grid]]) { o[t] = pack_float_to_unorm565(7u); }
