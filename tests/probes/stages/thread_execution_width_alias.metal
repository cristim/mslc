// EXPECT: valid
// MSL 5.2.3.6: thread_execution_width is an alias of threads_per_simdgroup.
// DISASM: BuiltIn SubgroupSize
kernel void k(device uint* o [[buffer(0)]],
              ushort w [[thread_execution_width]],
              ushort l [[thread_index_in_simdgroup]])
{
    o[l] = w;
}
