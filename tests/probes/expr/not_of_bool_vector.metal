// EXPECT: valid
// not(boolN) is !boolN, componentwise; not(scalar number) converts to bool as an if does.
// DISASM: OpLogicalNot %v3bool
// DISASM: OpLogicalNot %bool
kernel void k(device uint* o [[buffer(0)]], uint t [[thread_position_in_grid]]) {
    bool3 v = not(bool3(t > 1u, t > 2u, t > 3u));
    bool s = not(1);
    o[t] = (v.x ? 1u : 0u) + (v.y ? 2u : 0u) + (v.z ? 4u : 0u) + (s ? 8u : 0u);
}
