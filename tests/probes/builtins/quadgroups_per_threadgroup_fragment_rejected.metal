// EXPECT: error builtin "quadgroups_per_threadgroup" is not available in a fragment function
#include <metal_stdlib>
using namespace metal;
fragment float4 f(uint x [[quadgroups_per_threadgroup]]) { return float4(float(x)); }
