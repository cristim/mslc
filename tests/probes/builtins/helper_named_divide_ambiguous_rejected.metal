// EXPECT: error also matches the standard library's "divide"
// Apple: call to 'divide' is ambiguous.
#include <metal_stdlib>
using namespace metal;
float divide(float a, float b) { return a / b; }
kernel void k(device uint* o [[buffer(0)]], uint t [[thread_position_in_grid]]) { o[t] = uint(divide(4.0f, 2.0f)); }
