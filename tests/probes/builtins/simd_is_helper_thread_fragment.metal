// EXPECT: valid
// DISASM: OpCapability DemoteToHelperInvocation
// DISASM: OpExtension "SPV_EXT_demote_to_helper_invocation"
// DISASM-MATCH: OpIsHelperInvocationEXT %bool
// DISASM-NOT: BuiltIn HelperInvocation
// DISASM-ENTRY-BUILTINS: fs FragCoord
// DISASM-NOT: GroupNonUniform
// simd_is_helper_thread is OpIsHelperInvocationEXT, which follows a demotion by discard_fragment() (the
// HelperInvocation input does not) and needs no subgroup capability.
#include <metal_stdlib>
using namespace metal;
static bool helperOrNot() { return simd_is_helper_thread(); }
fragment float4 fs(float4 p [[position]]) { return float4(helperOrNot() ? 1.0 : 0.0); }
