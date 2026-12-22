// EXPECT: valid
// C++17 [expr.eq]: c != nullptr compares the address with 0.
// DISASM-CAPTURE: (%[0-9]+) = OpINotEqual %bool %[0-9]+ %ulong_0[_0-9]*
// DISASM-NOT: OpIEqual
// DISASM-NOT: OpLogicalNot
// DISASM-MATCH-CAPTURED: OpSelect %uint $1[^0-9]
kernel void null_pointer_compare_argument(device uint *o [[buffer(0)]], constant uint *c [[buffer(1)]], uint g [[thread_position_in_grid]])
{
    o[g] = uint(c != nullptr);
}
