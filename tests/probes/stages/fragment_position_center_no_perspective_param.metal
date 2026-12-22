// EXPECT: valid
// DISASM: BuiltIn FragCoord
// DISASM-NOT: NoPerspective
// MSL 5.4: the one interpolation attribute [[position]] takes. FragCoord already means it.
fragment float4 f(float4 p [[position, center_no_perspective]]) { return p; }
