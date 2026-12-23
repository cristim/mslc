// EXPECT: error a parameter pack of an entry-point template is not lowered
#include <metal_stdlib>
using namespace metal;
template <typename... Ts> kernel void e(device Ts *... p [[buffer(0)]]) {}
kernel void parameter_pack_entry_template_rejected(device uint *o [[buffer(0)]], uint i [[thread_position_in_grid]]) { o[0] = i; }
