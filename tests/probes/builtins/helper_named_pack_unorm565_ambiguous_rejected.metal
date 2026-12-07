// EXPECT: error also matches the standard library's "pack_float_to_unorm565"
// Apple: call to 'pack_float_to_unorm565' is ambiguous.
#include <metal_stdlib>
using namespace metal;
uint pack_float_to_unorm565(float3 a) { return 1u; }
kernel void k(device uint* o [[buffer(0)]], uint t [[thread_position_in_grid]]) { o[t] = pack_float_to_unorm565(float3(1.0)); }
