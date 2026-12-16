// EXPECT: valid
// DISASM-CAPTURE: OpStore (%[0-9]+) %[0-9]+[^%A-Za-z]*OpStore (%[0-9]+) %[0-9]+[^%A-Za-z]*OpStore (%[0-9]+) %[0-9]+[^%A-Za-z]*OpStore (%[0-9]+) %int_0
// DISASM-CAPTURE: OpAccessChain %_ptr_Function_float %[0-9]+ %uint_0[_0-9]* %[0-9]+[^%A-Za-z]*%[0-9]+ = OpLoad %float %[0-9]+[^%A-Za-z]*%[0-9]+ = OpLoad %int (%[0-9]+)[^%A-Za-z]*%[0-9]+ = OpIMul %int %[0-9]+ %int_8[_0-9]*[^%A-Za-z]*%[0-9]+ = OpLoad %int (%[0-9]+)
// DISASM-MATCH-CAPTURED: OpLoad %int $4[^%A-Za-z]*%[0-9]+ = OpIMul %int %[0-9]+ %int_8[_0-9]*[^%A-Za-z]*%[0-9]+ = OpLoad %int $6[^%A-Za-z]*%[0-9]+ = OpIAdd %int %[0-9]+ %[0-9]+[^%A-Za-z]*%[0-9]+ = OpAccessChain %_ptr_Function_float $3 %uint_0[_0-9]* %[0-9]+[^%A-Za-z]*%[0-9]+ = OpLoad %float %[0-9]+[^%A-Za-z]*OpStore %[0-9]+ %[0-9]+[^%A-Za-z]*OpStore $5 %int_0
// DISASM-MATCH-CAPTURED: OpLoad %int $4[^%A-Za-z]*%[0-9]+ = OpIMul %int %[0-9]+ %int_8[_0-9]*[^%A-Za-z]*%[0-9]+ = OpLoad %int $5[^%A-Za-z]*%[0-9]+ = OpIAdd %int %[0-9]+ %[0-9]+[^%A-Za-z]*%[0-9]+ = OpAccessChain %_ptr_Function_float $1 %uint_0[_0-9]* %[0-9]+[^%A-Za-z]*%[0-9]+ = OpLoad %float %[0-9]+[^%A-Za-z]*%[0-9]+ = OpLoad %int $5[^%A-Za-z]*%[0-9]+ = OpIMul %int %[0-9]+ %int_8[_0-9]*[^%A-Za-z]*%[0-9]+ = OpLoad %int $6[^%A-Za-z]*%[0-9]+ = OpIAdd %int %[0-9]+ %[0-9]+[^%A-Za-z]*%[0-9]+ = OpAccessChain %_ptr_Function_float $2 
// DISASM-MATCH-CAPTURED: OpLoad %int $5[^%A-Za-z]*%[0-9]+ = OpIAdd %int %[0-9]+ %int_1[_0-9]*[^%A-Za-z]*OpStore $5 
// DISASM-CAPTURE: (%[0-9]+) = OpFunctionParameter %_ptr_Function__struct_[0-9]+[^%A-Za-z]*%[0-9]+ = OpFunctionParameter %_struct_[0-9]+[^%A-Za-z]*%[0-9]+ = OpFunctionParameter %_struct_[0-9]+[^%A-Za-z]*%[0-9]+ = OpFunctionParameter %_struct_[0-9]+
// DISASM-MATCH-CAPTURED: OpLoad %int $4[^%A-Za-z]*%[0-9]+ = OpIMul %int %[0-9]+ %int_8[_0-9]*[^%A-Za-z]*%[0-9]+ = OpLoad %int $6[^%A-Za-z]*%[0-9]+ = OpIAdd %int %[0-9]+ %[0-9]+[^%A-Za-z]*%[0-9]+ = OpAccessChain %_ptr_Function_float $7 %uint_0[_0-9]* %[0-9]+[^%A-Za-z]*%[0-9]+ = OpLoad %float %[0-9]+[^%A-Za-z]*OpStore 
// DISASM-NOT: OpISub
// DISASM-NOT: OpFMul
// The shape of simdgroup_multiply_accumulate: the sum starts from c[r][j], each step is fma(a[r][k], b[k][j], sum) with k
// counting up from 0, and the result goes to d[r][j]. The values are compared with Apple by tests/diffcheck.
#include <metal_stdlib>
using namespace metal;
kernel void k(device float* a [[buffer(0)]], device float* o [[buffer(1)]]) {
	simdgroup_float8x8 x, y, c, d;
	simdgroup_load(x, a);
	simdgroup_load(y, a + 64);
	simdgroup_load(c, a + 128);
	simdgroup_multiply_accumulate(d, x, y, c);
	simdgroup_store(d, o);
}
