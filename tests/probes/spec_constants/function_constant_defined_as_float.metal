// EXPECT: valid
// DISASM-CAPTURE: OpDecorate (%[A-Za-z0-9_]+) SpecId 131072
// DISASM-MATCH-CAPTURED: OpSelect %float $1
//
// is_function_constant_defined gives a bool, which converts to the float that holds it.
constant float s [[function_constant(0)]];
constant float f = is_function_constant_defined(s);
kernel void k(device float* out [[buffer(0)]]) { out[0] = f; }
