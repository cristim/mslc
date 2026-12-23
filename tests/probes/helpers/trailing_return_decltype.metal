// EXPECT: valid
// DISASM-MATCH: OpFunctionCall %float
// DISASM-MATCH: OpConvertSToF %float
// DISASM-NOT: OpIAdd
//
// "-> decltype(a + b)" names the parameters: int + float is float, so a returned int is converted. The operand
// is not evaluated, so the "a++" in it adds nothing.
#include <metal_stdlib>
using namespace metal;
auto first(int a, float b) -> decltype(a + b) { return a; }
auto same(int a) -> decltype(a++) { return a; }
kernel void k(device float* out [[buffer(0)]], uint i [[thread_position_in_grid]])
{ out[i] = first(int(i), 0.5f) + float(same(int(i))); }
