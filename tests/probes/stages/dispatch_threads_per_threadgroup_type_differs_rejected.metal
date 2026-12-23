// EXPECT: error which has to have the same element type as the function's thread_position_in_threadgroup
// MSL 5.2.3.6: the two threadgroup sizes are one type.
kernel void k(device uint* o [[buffer(0)]],
              uint t [[threads_per_threadgroup]],
              ushort d [[dispatch_threads_per_threadgroup]])
{
    o[0] = 0;
}
