// EXPECT: valid
// DISASM: %48 = OpFConvert %float %47
// DISASM: %49 = OpDPdx %float %48
// DISASM: %58 = OpFConvert %half %57
// DISASM: %59 = OpExtInst %half %30 FAbs %58
// DISASM: %60 = OpDPdy %float %48
// DISASM: %69 = OpFConvert %half %68
// DISASM: %70 = OpExtInst %half %30 FAbs %69
// DISASM: %71 = OpFAdd %half %59 %70
// DISASM-ORDER: %48 = OpFConvert %float %47
// DISASM-ORDER: %71 = OpFAdd %half %59 %70
// Lowering: half -> float32 OpDPdx and OpDPdy, each narrowed to half, FAbs, half OpFAdd (matches Apple, #173).
// The exact SSA ids are pinned deliberately: a generic substring also matches
// an unrelated conversion in this fixture family (caught during review for
// the scalar probe). Do not loosen these pins to a bare substring without
// re-checking against a real disassembly first.
struct In { float4 position [[position]]; half v [[user(locn0)]]; };
fragment float4 main(In p [[stage_in]]) { return float4(float(metal::fwidth(p.v))); }
