// EXPECT: valid
// The alternative tokens are the operators they spell, so these compile to the same instructions.
// DISASM: OpLogicalNot
// DISASM: OpBitwiseAnd
// DISASM: OpBitwiseOr
// DISASM: OpBitwiseXor
// DISASM: OpNot
// DISASM: OpINotEqual
kernel void k(device uint* o [[buffer(0)]], uint t [[thread_position_in_grid]]) {
    bool a = t > 1u;
    bool b = not a;
    bool c = a and b;
    bool d = a or b;
    uint x = (t bitand 6u) bitor (t xor 3u);
    uint y = compl x;
    bool e = x not_eq y;
    uint z = 1u;
    z and_eq t;
    z or_eq 4u;
    z xor_eq 2u;
    o[t] = (c ? 1u : 0u) + (d ? 2u : 0u) + (e ? 4u : 0u) + y + z;
}
