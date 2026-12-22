// EXPECT: valid
// MSL 5.2.3.1: [[vertex_id]] as a ushort.
// DISASM: BuiltIn VertexIndex
// DISASM-NOT: OpCapability DrawParameters
#include <metal_stdlib>
using namespace metal;
vertex float4 v(ushort i [[vertex_id]]) { return float4(float(i), 0.0f, 0.0f, 1.0f); }
