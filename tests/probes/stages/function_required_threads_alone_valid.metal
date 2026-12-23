// EXPECT: valid
// MSL 4.1 section 5.1.3: constant expressions, the attribute in a list with others, and a module whose only kernel
// has a required size, which declares no workgroup size specialization constant.
// DISASM-ENTRY-MODES: renamed LocalSize 6 2 3, SignedZeroInfNanPreserve 32
// DISASM-NO-MATCH: SpecId [012]
// REFLECT: "required_threads_per_threadgroup": [6, 2, 3]
#include <metal_stdlib>
using namespace metal;
#define WIDTH 3
constant uint kDepth = 3;
[[kernel, host_name("renamed"), required_threads_per_threadgroup(WIDTH * 2, 2, kDepth)]]
void fixed(device uint* d [[buffer(0)]], uint i [[thread_index_in_threadgroup]]) { d[i] = i; }
