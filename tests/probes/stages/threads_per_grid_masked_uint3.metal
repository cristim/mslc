// EXPECT: valid
// FLAG: --mask-grid-size
// MSL 5.2.3.6: each component of the grid size is selected against its own grid constant.
// DISASM-CAPTURE: (%[0-9A-Za-z_]+) = OpSpecConstant %uint 4294967295[^%]*(%[0-9A-Za-z_]+) = OpSpecConstant %uint 4294967295[^%]*(%[0-9A-Za-z_]+) = OpSpecConstant %uint 4294967295
// DISASM-MATCH-CAPTURED: OpSelect %uint %[0-9A-Za-z_]+ $1[^0-9A-Za-z_]
// DISASM-MATCH-CAPTURED: OpSelect %uint %[0-9A-Za-z_]+ $2[^0-9A-Za-z_]
// DISASM-MATCH-CAPTURED: OpSelect %uint %[0-9A-Za-z_]+ $3[^0-9A-Za-z_]
// DISASM-MATCH-CAPTURED: OpULessThan %bool $1[^0-9A-Za-z_]
// DISASM-MATCH-CAPTURED: OpULessThan %bool $2[^0-9A-Za-z_]
// DISASM-MATCH-CAPTURED: OpULessThan %bool $3[^0-9A-Za-z_]
kernel void k(device uint* o [[buffer(0)]],
              uint3 n [[threads_per_grid]])
{
    o[0] = n.x;
    o[1] = n.y;
    o[2] = n.z;
}
