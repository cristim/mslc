// EXPECT: error repeats [[dispatch_threads_per_threadgroup]]
// MSL 5.2.3.6: once per function.
kernel void k(device uint* o [[buffer(0)]],
              uint a [[dispatch_threads_per_threadgroup]],
              uint b [[dispatch_threads_per_threadgroup]])
{
    o[0] = 0;
}
