// EXPECT: valid
// MSL 4.2: a program-scope bfloat3 constant keeps its lanes in order. 1, 2 and 3 are 0x3f80, 0x4000 and 0x4040.
// DISASM-CAPTURE: (%[_a-zA-Z0-9]+) = OpConstantComposite %_struct_[0-9]+ %ushort_16256
// DISASM-CAPTURE: (%[_a-zA-Z0-9]+) = OpConstantComposite %_struct_[0-9]+ %ushort_16384
// DISASM-CAPTURE: (%[_a-zA-Z0-9]+) = OpConstantComposite %_struct_[0-9]+ %ushort_16448
// DISASM-MATCH-CAPTURED: OpConstantComposite %_arr_[_a-zA-Z0-9]+ $1 $2 $3
constant bfloat3 c = bfloat3(1.0bf, 2.0bf, 3.0bf);
kernel void k(device bfloat3* o [[buffer(0)]]) { o[0] = c; }
