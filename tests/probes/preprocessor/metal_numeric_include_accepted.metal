// EXPECT: valid
// <metal_numeric> only holds helpers for the library's own reductions, so it reads as <metal_stdlib>.
#include <metal_numeric>
using namespace metal;
kernel void metal_numeric_include_accepted(device uint* out [[buffer(0)]], uint i [[thread_position_in_grid]])
{ out[i] = i; }
