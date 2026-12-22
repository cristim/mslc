// EXPECT: valid
// MSL 5.2.3.6: ushort2, the same value as threads_per_threadgroup.
// DISASM-MATCH: OpCompositeConstruct %v2ushort
// DISASM-MATCH: OpUConvert %ushort
kernel void k(device uint* o [[buffer(0)]],
              ushort2 d [[dispatch_threads_per_threadgroup]],
              ushort2 t [[threads_per_threadgroup]],
              ushort2 p [[thread_position_in_threadgroup]])
{
    o[p.x] = d.x + d.y + t.x;
}
