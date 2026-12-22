// EXPECT valid, o[0] = 2: an auto helper first called with an offset pointer (function type must hold the offset)
#include <metal_stdlib>
using namespace metal;
auto first(thread float* p) { return p[0]; }
kernel void k(device float* o [[buffer(0)]], uint i [[thread_position_in_grid]])
{ float a[4] = { 1, 2, 3, 4 }; o[0] = first(a + 1); }
