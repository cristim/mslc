// EXPECT: valid
// MSL 5.2.3.6: uint, ushort and uint2.
// DISASM-MATCH: OpUConvert %ushort
// DISASM-MATCH: OpCompositeConstruct %v2uint
kernel void a(device uint* o [[buffer(0)]],
              uint d [[dispatch_threads_per_threadgroup]])
{
    o[0] = d;
}
kernel void b(device uint* o [[buffer(0)]],
              ushort d [[dispatch_threads_per_threadgroup]])
{
    o[0] = d;
}
kernel void c(device uint* o [[buffer(0)]],
              uint2 d [[dispatch_threads_per_threadgroup]])
{
    o[0] = d.x + d.y;
}
