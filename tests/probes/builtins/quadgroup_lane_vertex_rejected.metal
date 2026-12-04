// EXPECT: error builtin "thread_index_in_quadgroup" is not available in a vertex function
#include <metal_stdlib>
using namespace metal;
struct V { float4 p [[position]]; };
vertex V v(uint x [[thread_index_in_quadgroup]]) { V r; r.p = float4(float(x)); return r; }
