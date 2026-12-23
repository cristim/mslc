// EXPECT: valid
// MSL 5.2.3.6: ushort, ushort2 and uint2.
// DISASM-MATCH: OpUConvert %ushort
// DISASM-MATCH: OpCompositeConstruct %v2ushort
// DISASM-MATCH: OpCompositeConstruct %v2uint
kernel void a(device uint* o [[buffer(0)]],
              ushort n [[threads_per_grid]])
{
    o[0] = n;
}
kernel void b(device uint* o [[buffer(0)]],
              ushort2 n [[threads_per_grid]])
{
    o[0] = n.x + n.y;
}
kernel void c(device uint* o [[buffer(0)]],
              uint2 n [[threads_per_grid]])
{
    o[0] = n.x + n.y;
}
