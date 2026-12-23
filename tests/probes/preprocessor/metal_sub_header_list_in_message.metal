// EXPECT: error <metal_config>, <metal_compute>, <metal_simdgroup>, <metal_uniform> and <metal_interpolate>
// The rejection names every sub-header mslc does read, ending with the last three.
#include <metal_raytracing>
kernel void metal_sub_header_list_in_message(device uint* out [[buffer(0)]], uint i [[thread_position_in_grid]])
{ out[i] = i; }
