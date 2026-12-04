// EXPECT: error builtin "dispatch_quadgroups_per_threadgroup" is not available in a vertex function
#include <metal_stdlib>
using namespace metal;
struct V { float4 p [[position]]; };
vertex V v(uint x [[dispatch_quadgroups_per_threadgroup]]) { V r; r.p = float4(float(x)); return r; }
