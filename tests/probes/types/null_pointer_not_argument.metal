// EXPECT: valid
// C++17 [expr.unary.op]: !p converts p to bool and negates it.
// DISASM-MATCH: OpINotEqual %bool %[0-9]+ %ulong_0(_[0-9]+)?
// DISASM-MATCH: OpLogicalNot %bool %[0-9]+
kernel void null_pointer_not_argument(device uint *o [[buffer(0)]], constant uint *c [[buffer(1)]], uint g [[thread_position_in_grid]])
{
    if (!c) o[g] = 1;
}
