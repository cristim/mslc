// EXPECT: valid
// MSL 5.2.3.6: uint3.
// DISASM-MATCH: OpCompositeConstruct %v3uint
kernel void k(device uint* o [[buffer(0)]],
              uint3 d [[dispatch_threads_per_threadgroup]])
{
    o[0] = d.x + d.y + d.z;
}
