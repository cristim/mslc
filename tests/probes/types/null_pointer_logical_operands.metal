// EXPECT: valid
// C++17 [expr.log.and], [expr.log.or]: each operand converts to bool.
// DISASM-MATCH: OpINotEqual %bool %[0-9]+ %ulong_0(_[0-9]+)?
// DISASM: OpPhi %bool
kernel void null_pointer_logical_operands(device uint *o [[buffer(0)]], constant uint *c [[buffer(1)]], uint g [[thread_position_in_grid]])
{
    if ((c && g > 1) || o) o[g] = 1;
}
