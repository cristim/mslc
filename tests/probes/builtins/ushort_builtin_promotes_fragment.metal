// EXPECT: valid
// DISASM: OpCapability Int16
// DISASM: OpSDiv %int
// DISASM: OpSLessThan
// DISASM-NOT: OpISub %uint
// DISASM-NOT: OpUDiv
// DISASM-NOT: OpULessThan
//
// MSL 3.1 (C++ integral promotion): a ushort built-in of a fragment function is an int in arithmetic too.
#include <metal_stdlib>
using namespace metal;
fragment float4 fs(float4 p [[position]], ushort l [[thread_index_in_simdgroup]],
    ushort n [[threads_per_simdgroup]], ushort q [[thread_index_in_quadgroup]])
{
    return float4((l - 5) / 2, (n - 100) / 2, (q - 5) / 2, l - 1 < 0);
}
