// EXPECT: valid
// DISASM: OpCapability ShaderLayer
// DISASM: OpCapability ShaderViewportIndex
// DISASM-CAPTURE: OpDecorate (%[A-Za-z_0-9]+) BuiltIn Layer
// DISASM-MATCH-CAPTURED: OpDecorate $1 Flat
// DISASM-CAPTURE: OpDecorate (%[A-Za-z_0-9]+) BuiltIn ViewportIndex
// DISASM-MATCH-CAPTURED: OpDecorate $2 Flat
// MSL 5.2.3.4, Table 5.5.
fragment float4 f(ushort l [[render_target_array_index]], uint v [[viewport_array_index]]) {
	return float4(float(l), float(v), 0.0, 1.0);
}
