// EXPECT: valid
// DISASM-MATCH: OpINotEqual %bool %[0-9a-z_]+ %ulong_0
// DISASM-MATCH: OpIEqual %bool %[0-9a-z_]+ %ushort_15
// An auto local takes a vote's type, so .all() and .any() still work on it.
#include <metal_stdlib>
using namespace metal;
kernel void k(device uint* out [[buffer(0)]], uint tid [[thread_position_in_grid]])
{
    auto s = simd_ballot(tid < 2);
    auto q = quad_ballot(tid < 2);
    out[tid] = (s.any() ? 1u : 0u) | (q.all() ? 2u : 0u);
}
