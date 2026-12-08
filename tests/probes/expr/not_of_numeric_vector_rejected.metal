// EXPECT: error a condition has to be a bool or a numeric scalar
// Apple: "invalid argument type 'int3' to unary expression".
kernel void k(device uint* o [[buffer(0)]], uint t [[thread_position_in_grid]]) {
    bool3 v = not(int3(1, 0, 1));
    o[t] = v.x ? 1u : 0u;
}
