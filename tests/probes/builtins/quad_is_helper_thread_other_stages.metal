// EXPECT: valid
// DISASM-NOT: HelperInvocation
// DISASM: OpConstantFalse
// DISASM-NOT: DemoteToHelperInvocation
// Apple accepts quad_is_helper_thread outside a fragment function; no thread there is a helper, so it is false.
#include <metal_stdlib>
using namespace metal;
vertex float4 vs() { return float4(quad_is_helper_thread() ? 1.0f : 0.0f); }
kernel void k(device uint *o [[buffer(0)]], uint i [[thread_position_in_grid]]) { o[i] = quad_is_helper_thread() ? 7u : 3u; }
