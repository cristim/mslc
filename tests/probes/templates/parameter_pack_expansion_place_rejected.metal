// EXPECT: error "xs" names a parameter pack that is not expanded here
#include <metal_stdlib>
using namespace metal;
template <typename... Ts> void f(Ts... xs) { xs...; }
kernel void parameter_pack_expansion_place_rejected(device uint *o [[buffer(0)]], uint i [[thread_position_in_grid]]) { f(i); }
