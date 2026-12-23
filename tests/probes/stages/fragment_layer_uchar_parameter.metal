// EXPECT: valid
// DISASM: BuiltIn Layer
// MSL 5.2.3.4, Table 5.5: uchar, ushort or uint.
fragment float4 f(uchar l [[render_target_array_index]]) { return float4(float(l)); }
