// EXPECT: error two entry points are named "main0"
// MSL 4.1 section 5.1.10. --stage selecting one of them does not make the name unique.
// FLAG: --stage
// FLAG: vertex
#include <metal_stdlib>
using namespace metal;
vertex float4 main0(uint i [[vertex_id]]) { return float4(i); }
fragment float4 main0(float4 p [[position]]) { return p; }
