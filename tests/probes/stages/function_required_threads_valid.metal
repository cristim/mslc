// EXPECT: valid
// MSL 4.1 section 5.1.3: a kernel with [[required_threads_per_threadgroup]] has that size as a literal LocalSize,
// which its own [[threads_per_threadgroup]] reads; --local-size and specialization constants 0 to 2 are for the
// other kernels.
// FLAG: --local-size
// FLAG: 8
// FLAG: 3
// FLAG: 1
// DISASM-ENTRY-MODES: fixed LocalSize 4 2 1, SignedZeroInfNanPreserve 32
// DISASM-ENTRY-MODES: open LocalSizeId % % %, SignedZeroInfNanPreserve 32
// DISASM-MATCH: OpCompositeConstruct %v3uint %uint_4[_0-9]* %uint_2[_0-9]* %uint_1[_0-9]*
// REFLECT-COUNT: 1 "required_threads_per_threadgroup": [4, 2, 1]
// REFLECT-COUNT: 1 "required_threads_per_threadgroup"
// REFLECT-COUNT: 1 "local_size": [4, 2, 1]
// REFLECT-COUNT: 1 "local_size": [8, 3, 1]
#include <metal_stdlib>
using namespace metal;
[[required_threads_per_threadgroup(4, 2, 1)]] kernel void fixed(device uint3* d [[buffer(0)]],
	uint3 size [[threads_per_threadgroup]]) { d[0] = size; }
kernel void open(device uint3* d [[buffer(0)]], uint3 size [[threads_per_threadgroup]]) { d[0] = size; }
