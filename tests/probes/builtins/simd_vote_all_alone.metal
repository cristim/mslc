// EXPECT: valid
// DISASM: BuiltIn SubgroupSize
// simd_vote.all() reads SubgroupSize, which has to be in the entry interface even when no quad or lane call
// in the kernel declares it (spirv-val rejects an undeclared interface variable).
#include <metal_stdlib>
using namespace metal;
kernel void k(device uint* out [[buffer(0)]], uint tid [[thread_position_in_grid]])
{
    simd_vote v = simd_ballot(tid < 2);
    out[tid] = v.all() ? 1u : 0u;
}
