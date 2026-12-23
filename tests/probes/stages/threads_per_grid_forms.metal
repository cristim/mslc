// EXPECT: valid
// MSL 5.2.3.6: ushort3, beside a threadgroups_per_grid that reads the same built-in.
// DISASM-MATCH: OpCompositeConstruct %v3ushort
// DISASM-ENTRY-BUILTINS: k GlobalInvocationId, NumWorkgroups
kernel void k(device uint* o [[buffer(0)]],
              ushort3 n [[threads_per_grid]],
              ushort3 p [[thread_position_in_grid]],
              uint3 g [[threadgroups_per_grid]])
{
    o[p.x] = n.x + n.y + n.z + g.x;
}
