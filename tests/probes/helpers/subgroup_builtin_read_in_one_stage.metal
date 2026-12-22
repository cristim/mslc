// EXPECT: valid
// A helper both stages reach reads SubgroupSize in the kernel one only, so a fragment that reaches it lists nothing for it.
// DISASM-ENTRY-BUILTINS: k SubgroupSize
// DISASM-ENTRY-BUILTINS: n SubgroupSize
// DISASM-ENTRY-BUILTINS: a SubgroupSize, SubgroupLocalInvocationId
// DISASM-ENTRY-BUILTINS: b
#include <metal_stdlib>
using namespace metal;
#include <metal_simdgroup_matrix>
void g(device float*o) { simdgroup_float8x8 m; simdgroup_load(m,o); simdgroup_store(m,o); }
kernel void k(device float*o [[buffer(0)]]) { g(o); }
kernel void n(device float*o [[buffer(0)]], uint s [[threads_per_simdgroup]]) { g(o); o[0]=s; }
fragment float4 a(device float*o [[buffer(0)]]) { g(o); return float4(simd_shuffle_rotate_up(1u,1)); }
fragment float4 b(device float*o [[buffer(0)]]) { g(o); return float4(0); }
