// EXPECT: error repeats [[thread_execution_width]]
// MSL 5.2.3.6: a function takes it once, and the diagnostic names it as written.
kernel void k(device uint* o [[buffer(0)]],
              uint a [[thread_execution_width]],
              uint b [[thread_execution_width]])
{
    o[0] = a + b;
}
