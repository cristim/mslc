// EXPECT: error expected a variable name
// "not" is an operator token, so Apple rejects it as a variable name.
kernel void k(device uint* o [[buffer(0)]], uint t [[thread_position_in_grid]]) {
    int not = 1;
    o[t] = uint(not);
}
