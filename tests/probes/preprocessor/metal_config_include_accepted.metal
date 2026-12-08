// EXPECT: valid
// <metal_config> holds the library's configuration macros, so it reads as <metal_stdlib>.
#include <metal_config>
using namespace metal;
kernel void metal_config_include_accepted(device uint* out [[buffer(0)]], uint i [[thread_position_in_grid]])
{ out[i] = i; }
