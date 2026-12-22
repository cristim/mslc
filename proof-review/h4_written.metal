// EXPECT: valid; the parameters are ordinary writable locals, passed by reference and by value
#include <metal_stdlib>
using namespace metal;
static void bump(thread uint2& v) { v += 1; }
static uint sum(ushort2 v) { return v.x + v.y; }
kernel void k(device uint* o [[buffer(0)]], uint2 n [[threads_per_grid]], ushort2 d [[dispatch_threads_per_threadgroup]])
{ bump(n); d.y = 3; o[0] = n.x + n.y + sum(d); }
