// EXPECT: error pointer type must have explicit address space qualifier
// An array suffix makes a pointer, which needs an address space, on a builtin too.
kernel void k(uint i[] [[thread_position_in_grid]], device uint *o [[buffer(0)]]) { o[0] = 1; }
