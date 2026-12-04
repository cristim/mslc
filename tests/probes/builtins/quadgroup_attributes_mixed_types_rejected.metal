// EXPECT: error has to be the same type as the function's other quadgroup attributes
// Apple: "expecting input declarations with matching types".
#include <metal_stdlib>
using namespace metal;
kernel void k(device uint* out [[buffer(0)]], uint a [[thread_index_in_quadgroup]], ushort b [[quadgroup_index_in_threadgroup]]) { out[0] = a + b; }
