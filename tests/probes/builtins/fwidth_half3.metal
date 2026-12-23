// EXPECT: valid
// DISASM: %54 = OpFConvert %v3float %53
// DISASM: %55 = OpDPdx %v3float %54
// DISASM: %66 = OpFConvert %v3half %65
// DISASM: %67 = OpExtInst %v3half %33 FAbs %66
// DISASM: %68 = OpDPdy %v3float %54
// DISASM: %79 = OpFConvert %v3half %78
// DISASM: %80 = OpExtInst %v3half %33 FAbs %79
// DISASM: %81 = OpFAdd %v3half %67 %80
// DISASM-ORDER: %54 = OpFConvert %v3float %53
// DISASM-ORDER: %81 = OpFAdd %v3half %67 %80
// Lowering: half -> float32 OpDPdx and OpDPdy, each narrowed to half, FAbs, half OpFAdd (matches Apple, #173).
// The exact SSA ids are pinned deliberately: a generic substring also matches
// an unrelated conversion in this fixture family (caught during review for
// the scalar probe). Do not loosen these pins to a bare substring without
// re-checking against a real disassembly first.
struct In { float4 position [[position]]; half3 v [[user(locn0)]]; };
fragment float4 main(In p [[stage_in]]) { half3 width = fwidth(p.v); return float4(float(width.x)); }
