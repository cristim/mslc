// EXPECT: error a parameter pack of an alias template is not lowered
#include <metal_stdlib>
using namespace metal;
template <typename... Ts> using A = uint;
kernel void parameter_pack_alias_template_rejected(device uint *o [[buffer(0)]], uint i [[thread_position_in_grid]]) { o[0] = i; }
