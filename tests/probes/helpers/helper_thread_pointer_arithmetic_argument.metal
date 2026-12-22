// EXPECT: valid
//
// MSL 4.3: f(a + 1) passes the array and an element offset.
#include <metal_stdlib>
using namespace metal;
void f(thread float *p) { p[0] = 3.0; }
kernel void helper_thread_pointer_arithmetic_argument_rejected(device float *out [[buffer(0)]])
{ float a[4]; a[1] = 0.0; f(a + 1); out[0] = a[1]; }
