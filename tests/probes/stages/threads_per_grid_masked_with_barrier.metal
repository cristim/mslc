// EXPECT: valid
// FLAG: --mask-grid-size
// MSL 5.2.3.6: a kernel with a barrier has no grid size constants and reads whole threadgroups.
// DISASM: BuiltIn NumWorkgroups
// DISASM-NOT: OpSelect
// REFLECT-NOT: grid_size_spec_ids
kernel void k(device uint* o [[buffer(0)]],
              uint n [[threads_per_grid]])
{
    threadgroup_barrier(mem_flags::mem_threadgroup);
    o[0] = n;
}
