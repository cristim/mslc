// EXPECT: valid
// DISASM: %62 = OpFConvert %float %61
// DISASM: %63 = OpDPdx %float %62
// DISASM: %72 = OpFConvert %half %71
// DISASM: %73 = OpExtInst %half %30 FAbs %72
// DISASM: %74 = OpDPdy %float %62
// DISASM: %83 = OpFConvert %half %82
// DISASM: %84 = OpExtInst %half %30 FAbs %83
// DISASM: %85 = OpFAdd %half %73 %84
// DISASM-ORDER: %62 = OpFConvert %float %61
// DISASM-ORDER: %85 = OpFAdd %half %73 %84
// Lowering: half -> float32 OpDPdx and OpDPdy, each narrowed to half, FAbs, half OpFAdd (matches Apple, #173).
// The exact SSA ids are pinned deliberately: a generic substring also matches
// an unrelated conversion in this fixture (caught during review). Do not
// loosen these pins to a bare substring without re-checking against a real
// disassembly first.
struct In { float4 position [[position]]; half v [[user(locn0)]]; };
half footprint(half value) { return fwidth(value) + value; }
fragment float4 main(In p [[stage_in]]) { return float4(float(footprint(p.v))); }
