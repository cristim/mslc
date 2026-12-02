// EXPECT: error builtin "simdgroup_index_in_threadgroup" is not available in a fragment function
#include <metal_stdlib>
using namespace metal;
fragment float4 f(uint g [[simdgroup_index_in_threadgroup]]) { return float4(float(g)); }
