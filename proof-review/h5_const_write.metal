// EXPECT: error (assignment to a const parameter)
#include <metal_stdlib>
using namespace metal;
kernel void k(device uint* o [[buffer(0)]], const uint n [[threads_per_grid]]) { n = 2; o[0] = n; }
