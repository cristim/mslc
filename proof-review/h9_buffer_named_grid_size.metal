// EXPECT: valid; the names are only special inside [[ ]]
#include <metal_stdlib>
using namespace metal;
struct S { uint grid_size; uint threads_per_grid; };
kernel void k(device uint* o [[buffer(0)]], constant S& s [[buffer(1)]], uint grid_origin [[thread_position_in_grid]], uint threads_per_grid [[threads_per_grid]])
{ o[grid_origin] = s.grid_size + s.threads_per_grid + threads_per_grid; }
