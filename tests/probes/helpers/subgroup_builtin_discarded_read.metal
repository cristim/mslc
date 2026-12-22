// EXPECT: valid
// A read in an ignored initializer element is not one; an auto function first emitted there keeps its own.
// DISASM-ENTRY-BUILTINS: k GlobalInvocationId
// DISASM-ENTRY-BUILTINS: j GlobalInvocationId, SubgroupLocalInvocationId, SubgroupSize
// DISASM-ENTRY-BUILTINS: n GlobalInvocationId, SubgroupLocalInvocationId, SubgroupSize
#include <metal_stdlib>
using namespace metal;
auto h(uint x) { return simd_shuffle_rotate_up(x,1); }
kernel void k(device uint*o [[buffer(0)]], uint t [[thread_position_in_grid]]) { uint a = {{ 1u, quad_shuffle_up(2u,1) }}; o[t]=a; }
kernel void j(device uint*o [[buffer(0)]], uint t [[thread_position_in_grid]]) { uint a = {{ 1u, h(2u) }}; o[t]=a+quad_shuffle_up(2u,1)+h(3u); }
kernel void n(device uint*o [[buffer(0)]], uint t [[thread_position_in_grid]]) { o[t]=h(3u); }
