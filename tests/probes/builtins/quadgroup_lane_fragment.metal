// EXPECT: valid
// DISASM: OpCapability GroupNonUniform
// DISASM: BuiltIn SubgroupLocalInvocationId
// DISASM: Flat
// DISASM-MATCH: OpBitwiseAnd %uint %[0-9A-Za-z_]+ %uint_3[0-9_]*
//
// Apple takes thread_index_in_quadgroup in a fragment function as well as a kernel.
#include <metal_stdlib>
using namespace metal;
fragment float4 f(uint ql [[thread_index_in_quadgroup]]) { return float4(float(ql)); }
