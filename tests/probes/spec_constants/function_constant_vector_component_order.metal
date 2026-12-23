// EXPECT: valid
// DISASM-CAPTURE: OpDecorate (%[A-Za-z0-9_]+) SpecId 1048584
// DISASM-CAPTURE: OpDecorate (%[A-Za-z0-9_]+) SpecId 1048585
// DISASM-CAPTURE: OpDecorate (%[A-Za-z0-9_]+) SpecId 1048586
// DISASM-CAPTURE: OpDecorate (%[A-Za-z0-9_]+) SpecId 1048587
// DISASM-MATCH-CAPTURED: OpSpecConstantComposite %v4int $1 $2 $3 $4
//
// Component c of the vector function constant at index n is the composite's operand c, with SpecId
// 0x100000 + 4n + c.
constant int4 v [[function_constant(2)]];
kernel void k(device int4* out [[buffer(0)]]) { out[0] = v; }
