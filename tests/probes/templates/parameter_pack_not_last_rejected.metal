// EXPECT: error a template parameter pack that is not the last parameter
#include <metal_stdlib>
using namespace metal;
template <typename... Ts, typename U> U f(U u) { return u; }
kernel void parameter_pack_not_last_rejected(device uint *o [[buffer(0)]], uint i [[thread_position_in_grid]]) { o[0] = f(i); }
