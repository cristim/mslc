// EXPECT: valid
// DISASM-ORDER: OpDemoteToHelperInvocation
// DISASM-ORDER: OpAtomicIAdd
// DISASM-ORDER: OpDemoteToHelperInvocation
// DISASM-ORDER: OpImageWrite
// DISASM-NOT: OpKill
//
// MSL 6.11.1.3: the statements after discard_fragment() run, and their buffer, texture and atomic
// writes are discarded. Vulkan gives that to a demoted invocation: its stores and atomics have no
// effect on memory.
#include <metal_stdlib>
using namespace metal;
fragment float4 fs(float4 p [[position]], device uint* out [[buffer(0)]],
    device atomic_uint* count [[buffer(1)]], texture2d<float, access::write> t [[texture(0)]])
{
    discard_fragment();
    out[0] = atomic_fetch_add_explicit(count, 1u, memory_order_relaxed);
    t.write(float4(1.0), uint2(p.xy));
    return float4(1.0);
}
