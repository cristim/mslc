// EXPECT: error and parameter "a" points at int
// A threadgroup atomic array is not an int array.
#include <metal_stdlib>
using namespace metal;
void f(threadgroup int* a) { a[0] = 1; }
kernel void atomic_passed_to_a_plain_pointer_rejected(device int* out [[buffer(0)]])
{
    threadgroup atomic_int bins[4];
    f(bins);
}
