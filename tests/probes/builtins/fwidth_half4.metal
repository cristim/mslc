// EXPECT: valid
// DISASM: %52 = OpFConvert %v4float %51
// DISASM: %53 = OpDPdx %v4float %52
// DISASM: %64 = OpFConvert %v4half %63
// DISASM: %65 = OpExtInst %v4half %31 FAbs %64
// DISASM: %66 = OpDPdy %v4float %52
// DISASM: %77 = OpFConvert %v4half %76
// DISASM: %78 = OpExtInst %v4half %31 FAbs %77
// DISASM: %79 = OpFAdd %v4half %65 %78
// DISASM-ORDER: %52 = OpFConvert %v4float %51
// DISASM-ORDER: %79 = OpFAdd %v4half %65 %78
// Lowering: half -> float32 OpDPdx and OpDPdy, each narrowed to half, FAbs, half OpFAdd (matches Apple, #173).
// The exact SSA ids are pinned deliberately: a generic substring also matches
// an unrelated conversion in this fixture family (caught during review for
// the scalar probe). Do not loosen these pins to a bare substring without
// re-checking against a real disassembly first.
struct In { float4 position [[position]]; half4 v [[user(locn0)]]; };
fragment float4 main(In p [[stage_in]]) { half4 width = fwidth(p.v); return float4(float(width.x)); }
