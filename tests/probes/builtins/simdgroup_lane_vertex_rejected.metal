// EXPECT: error builtin "thread_index_in_simdgroup" is not available in a vertex function
#include <metal_stdlib>
using namespace metal;
vertex float4 v(uint lane [[thread_index_in_simdgroup]]) { return float4(float(lane)); }
