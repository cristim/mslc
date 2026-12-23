// EXPECT: valid
// MSL 4.1 section 5.1.3: what a kernel derives from its size reads the required one, between two kernels that
// share the specialization constants.
// DISASM-ENTRY-MODES: first LocalSizeId % % %, SignedZeroInfNanPreserve 32
// DISASM-ENTRY-MODES: fixed LocalSize 5 2 1, SignedZeroInfNanPreserve 32
// DISASM-ENTRY-MODES: last LocalSizeId % % %, SignedZeroInfNanPreserve 32
// DISASM-MATCH: OpIMul %uint %uint_5[_0-9]* %uint_2[_0-9]*
// REFLECT-COUNT: 1 "required_threads_per_threadgroup": [5, 2, 1]
#include <metal_stdlib>
using namespace metal;
kernel void first(device uint* d [[buffer(0)]], uint q [[quadgroups_per_threadgroup]]) { d[0] = q; }
[[required_threads_per_threadgroup(5, 2, 1)]] kernel void fixed(device uint* d [[buffer(0)]],
	uint q [[quadgroups_per_threadgroup]], ushort3 s [[threads_per_threadgroup]]) { d[0] = q; d[1] = s.x; }
kernel void last(device uint* d [[buffer(0)]], uint3 s [[threads_per_threadgroup]]) { d[0] = s.x; }
