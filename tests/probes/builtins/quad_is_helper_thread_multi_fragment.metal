// EXPECT: valid
// DISASM: OpDecorate %gl_HelperInvocation BuiltIn HelperInvocation
// DISASM: OpLoad %bool %gl_HelperInvocation
// DISASM: OpConstantFalse
// DISASM-ENTRY-BUILTINS: fs1 FragCoord, HelperInvocation
// DISASM-ENTRY-BUILTINS: fs2 FragCoord, HelperInvocation
// DISASM-ENTRY-BUILTINS: fs_tmpl FragCoord, HelperInvocation
// DISASM-ENTRY-BUILTINS: fs_unused FragCoord
// DISASM-ENTRY-BUILTINS: vs Position
// Two fragment entry points sharing a helper (and a template helper) share one HelperInvocation interface variable;
// an unrelated fragment entry point does not declare it, and vertex lowers the shared helper to constant false.
#include <metal_stdlib>
using namespace metal;
static bool helperOrNot() { return quad_is_helper_thread(); }
template <typename T>
static bool tmplHelper() { return quad_is_helper_thread(); }
vertex float4 vs() { return float4(helperOrNot() ? 1.0f : 0.0f); }
fragment float4 fs1(float4 p [[position]]) { return float4(helperOrNot() ? 1.0f : 0.0f); }
fragment float4 fs2(float4 p [[position]]) { return float4(helperOrNot() ? 0.5f : 0.0f); }
fragment float4 fs_tmpl(float4 p [[position]]) { return float4(tmplHelper<int>() ? 1.0f : 0.0f); }
fragment float4 fs_unused(float4 p [[position]]) { return float4(1.0f); }
