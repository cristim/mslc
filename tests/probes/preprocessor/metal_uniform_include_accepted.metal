// EXPECT: valid
#include <metal_uniform>
using namespace metal;
kernel void metal_uniform_include_accepted(device uint* out [[buffer(0)]], uint i [[thread_position_in_grid]])
{ out[i] = i; }
