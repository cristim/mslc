// EXPECT: valid
// MSL 5.2.3.1: [[base_instance]] as a ushort.
// DISASM: BuiltIn BaseInstance
// DISASM: OpCapability DrawParameters
#include <metal_stdlib>
using namespace metal;
vertex float4 v(ushort i [[base_instance]]) { return float4(float(i), 0.0f, 0.0f, 1.0f); }
