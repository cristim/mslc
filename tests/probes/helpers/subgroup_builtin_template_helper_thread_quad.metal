// EXPECT: valid
// A fragment template that asks simd_is_helper_thread and shuffles among the quad lists the lane, and no HelperInvocation input.
// DISASM: OpIsHelperInvocationEXT
// DISASM-NOT: BuiltIn HelperInvocation
// DISASM-ENTRY-BUILTINS: f FragCoord, SubgroupLocalInvocationId
#include <metal_stdlib>
using namespace metal;
template<typename T> T g(T x) { return simd_is_helper_thread() ? x : quad_shuffle_up(x, 1); }
fragment float4 f(float4 p [[position]]) { return float4(g(uint(p.x))); }
