// EXPECT: valid
// MSL 2.12.1, cristim/mslc#514: a write inside a helper to a texture it was passed encodes for sRGB as one in the
// kernel does. The helper takes the texture's Metal index after its parameters, so one call can be encoded and
// another not. Overloads each take their own.
// DISASM-MATCH: OpFunctionCall %void %[0-9A-Za-z_]+ %[0-9A-Za-z_]+ %[0-9A-Za-z_]+ %uint_2[^0-9]
// DISASM-MATCH: OpFunctionCall %void %[0-9A-Za-z_]+ %[0-9A-Za-z_]+ %[0-9A-Za-z_]+ %uint_5[^0-9]
// DISASM-MATCH: OpFunctionCall %void %[0-9A-Za-z_]+ %[0-9A-Za-z_]+ %[0-9A-Za-z_]+ %uint_8[^0-9]
// DISASM-MATCH: OpExtInst %v4float %[0-9A-Za-z_]+ Pow
// DISASM-MATCH: OpULessThan %bool %[0-9A-Za-z_]+ %uint_128
// DISASM-CAPTURE: (%[0-9A-Za-z_]+) = OpFunctionParameter %uint[^_0-9A-Za-z]
// The passed index picks the word (held inside the block's four) and the bit, which is kept only for an index
// a texture can have.
// DISASM-CAPTURE: (%[0-9A-Za-z_]+) = OpIAdd %uint %[0-9A-Za-z_]+ %uint_0[^0-9]
// DISASM-MATCH-CAPTURED: OpIAdd %uint $1 %uint_0
// DISASM-CAPTURE: (%[0-9A-Za-z_]+) = OpShiftRightLogical %uint %[0-9A-Za-z_]+ %uint_5[^0-9]
// DISASM-MATCH-CAPTURED: OpShiftRightLogical %uint $2 %uint_5
// DISASM-CAPTURE: (%[0-9A-Za-z_]+) = OpBitwiseAnd %uint %[0-9A-Za-z_]+ %uint_3[^0-9]
// DISASM-MATCH-CAPTURED: OpBitwiseAnd %uint $3 %uint_3
// DISASM-MATCH-CAPTURED: OpVectorExtractDynamic %uint %[0-9A-Za-z_]+ $4[^0-9]
// DISASM-CAPTURE: (%[0-9A-Za-z_]+) = OpShiftLeftLogical %uint %uint_1[_0-9]* %[0-9A-Za-z_]+
// DISASM-CAPTURE: (%[0-9A-Za-z_]+) = OpULessThan %bool %[0-9A-Za-z_]+ %uint_128
// DISASM-MATCH-CAPTURED: OpULessThan %bool $2 %uint_128
// DISASM-MATCH-CAPTURED: OpSelect %uint $6 $5 %uint_0[^0-9]
#include <metal_stdlib>
using namespace metal;
void put(texture2d<float, access::write> t, uint2 p) { t.write(float4(0.5), p); }
void put(texture2d<half, access::write> t, uint2 p) { t.write(half4(0.5), p); }
kernel void k(texture2d<float, access::write> a [[texture(2)]], texture2d<float, access::write> b [[texture(5)]],
              texture2d<half, access::write> c [[texture(8)]], uint2 p [[thread_position_in_grid]]) {
  put(a, p);
  put(b, p);
  put(c, p);
}
