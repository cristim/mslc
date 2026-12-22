// EXPECT valid, o[0] = 2: a pointer local passed to a helper (lowerArrayPointers must terminate)
#include <metal_stdlib>
using namespace metal;
float first(thread float* p) { return p[0]; }
kernel void k(device float* o [[buffer(0)]], uint i [[thread_position_in_grid]])
{ float a[4] = { 1, 2, 3, 4 }; thread float* p = a + 1; o[0] = first(p); }
