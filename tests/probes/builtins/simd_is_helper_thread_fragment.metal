// EXPECT: valid
// DISASM: OpDecorate %gl_HelperInvocation BuiltIn HelperInvocation
// DISASM: OpLoad %bool %gl_HelperInvocation
// DISASM-ENTRY-BUILTINS: fs FragCoord, HelperInvocation
// DISASM-NOT: GroupNonUniform
// simd_is_helper_thread reads the fragment's HelperInvocation input, which needs no subgroup capability.
#include <metal_stdlib>
using namespace metal;
static bool helperOrNot() { return simd_is_helper_thread(); }
fragment float4 fs(float4 p [[position]]) { return float4(helperOrNot() ? 1.0 : 0.0); }
