// EXPECT: valid
// MSL 5.2.3.1: [[instance_id]] as a ushort.
// DISASM: BuiltIn InstanceIndex
// DISASM-NOT: OpCapability DrawParameters
#include <metal_stdlib>
using namespace metal;
vertex float4 v(ushort i [[instance_id]]) { return float4(float(i), 0.0f, 0.0f, 1.0f); }
