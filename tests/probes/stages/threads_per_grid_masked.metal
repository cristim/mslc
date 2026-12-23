// EXPECT: valid
// FLAG: --mask-grid-size
// MSL 5.2.3.6: with the grid size constants, the grid size is the smaller of the constant and the
// threadgroup count times the threadgroup size, so a dispatch that sets no constant still reads the right value.
// DISASM: BuiltIn NumWorkgroups
// DISASM-CAPTURE: (%[0-9A-Za-z_]+) = OpSpecConstant %uint 4294967295
// DISASM-CAPTURE: (%[0-9A-Za-z_]+) = OpULessThan %bool (%[0-9A-Za-z_]+) (%[0-9A-Za-z_]+)
// DISASM-MATCH-CAPTURED: OpULessThan %bool $1 $4
// DISASM-MATCH-CAPTURED: OpSelect %uint $2 $1 $4
// REFLECT: "grid_size_spec_ids": [262144, 262145, 262146]
kernel void k(device uint* o [[buffer(0)]],
              uint n [[threads_per_grid]])
{
    o[0] = n;
}
