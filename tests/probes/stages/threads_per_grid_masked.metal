// EXPECT: valid
// FLAG: --mask-grid-size
// MSL 5.2.3.6: with the grid size constants, the grid size is the smaller of the constant and the
// threadgroup count times the threadgroup size, so a dispatch that sets no constant still reads the right value.
// DISASM: BuiltIn NumWorkgroups
// DISASM-MATCH: OpULessThan %bool
// DISASM-MATCH: OpSelect %uint
// REFLECT: "grid_size_spec_ids": [262144, 262145, 262146]
kernel void k(device uint* o [[buffer(0)]],
              uint n [[threads_per_grid]])
{
    o[0] = n;
}
