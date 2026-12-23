// EXPECT: valid
// The compare-exchange loop of a threadgroup atomic_float sub: it adds the negated value to the loaded bits,
// leaves for the merge block when they were exchanged and returns the float it loaded, not the sum.
// DISASM-CAPTURE: %([A-Za-z0-9_]+) = OpFNegate %float
// DISASM-CAPTURE: %([A-Za-z0-9_]+) = OpBitcast %float %
// DISASM-CAPTURE: OpLoopMerge %([A-Za-z0-9_]+) %([A-Za-z0-9_]+) None
// DISASM-MATCH-CAPTURED: OpFAdd %float %$2 %$1
// DISASM-MATCH-CAPTURED: OpBranchConditional %[A-Za-z0-9_]+ %$3 %$4
// DISASM-MATCH-CAPTURED: OpStore %[A-Za-z0-9_]+ %$2 Aligned
#include <metal_stdlib>
using namespace metal;
kernel void atomic_float_threadgroup_sub_loop(device float* out [[buffer(0)]])
{
    threadgroup atomic_float a;
    out[0] = atomic_fetch_sub_explicit(&a, 2.0f, memory_order_relaxed);
}
