// EXPECT: valid
// C++17 [expr.eq]: == and != between a pointer and nullptr or a literal 0, on either side.
// DISASM-MATCH: OpINotEqual %bool %[0-9]+ %ulong_0(_[0-9]+)?
// DISASM-MATCH: OpLogicalNot %bool %[0-9]+
kernel void null_pointer_compare_argument(device uint *o [[buffer(0)]], constant uint *c [[buffer(1)]], uint g [[thread_position_in_grid]])
{
    o[g] = uint(c != nullptr) + uint(nullptr == c) + uint(c == 0) + uint(0 != c);
}
