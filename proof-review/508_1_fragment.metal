// EXPECT: fragment: no OpISub %uint, OpUDiv; lane and size are ushort locals, division is OpSDiv %int
#include <metal_stdlib>
using namespace metal;
fragment float4 fs(float4 p [[position]], const ushort l [[thread_index_in_simdgroup]], ushort n [[threads_per_simdgroup]], ushort q [[thread_index_in_quadgroup]]) { return float4((l - 5) / 2, (n - 100) / 2, (q - 5) / 2, l - 1 < 0); }
