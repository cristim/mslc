// EXPECT: error builtin "quadgroup_index_in_threadgroup" is not available in a vertex function
#include <metal_stdlib>
using namespace metal;
struct V { float4 p [[position]]; };
vertex V v(uint x [[quadgroup_index_in_threadgroup]]) { V r; r.p = float4(float(x)); return r; }
