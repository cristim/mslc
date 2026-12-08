// EXPECT: valid
// <metal_array> is a <metal_stdlib> sub-header: mslc already lowers array<T, N>.
#include <metal_array>
using namespace metal;
kernel void metal_array_include_accepted(device int* out [[buffer(0)]], uint i [[thread_position_in_grid]])
{ array<int, 2> a = {1, 2}; out[i] = a[1]; }
