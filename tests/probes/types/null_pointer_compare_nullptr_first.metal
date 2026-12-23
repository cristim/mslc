// EXPECT: valid
// C++17 [expr.eq]: nullptr == c compares the address with 0 and negates it.
// DISASM-CAPTURE: (%[0-9]+) = OpINotEqual %bool %[0-9]+ %ulong_0[_0-9]*
// DISASM-NOT: OpIEqual
// DISASM-CAPTURE: (%[0-9]+) = OpLogicalNot %bool
// DISASM-MATCH-CAPTURED: OpLogicalNot %bool $1[^0-9]
// DISASM-MATCH-CAPTURED: OpSelect %uint $2[^0-9]
kernel void null_pointer_compare_nullptr_first(device uint *o [[buffer(0)]], constant uint *c [[buffer(1)]], uint g [[thread_position_in_grid]])
{
    o[g] = uint(nullptr == c);
}
