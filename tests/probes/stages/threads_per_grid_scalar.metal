// EXPECT: valid
// MSL 5.2.3.6: [[threads_per_grid]] without --mask-grid-size is the threadgroup count times the threadgroup size.
// DISASM: BuiltIn NumWorkgroups
// DISASM-MATCH: OpIMul %uint
// DISASM-NOT: OpSelect
kernel void k(device uint* o [[buffer(0)]],
              uint n [[threads_per_grid]])
{
    o[0] = n;
}
