// EXPECT: valid
// C++17 [expr.cond]: a conditional of a pointer and nullptr is that pointer type.
// DISASM-MATCH: OpConvertUToPtr %_ptr_PhysicalStorageBuffer_uint %ulong_0(_[0-9]+)?
// DISASM: OpSelect %ulong
// DISASM-MATCH: OpINotEqual %bool %[0-9]+ %ulong_0(_[0-9]+)?
kernel void null_pointer_conditional_arm(device uint *o [[buffer(0)]], constant uint *c [[buffer(1)]], uint g [[thread_position_in_grid]])
{
    constant uint *p = g > 1 ? c : nullptr;
    constant uint *q = g > 2 ? nullptr : c;
    if (p) o[g] = p[0];
    if (q) o[g] = q[0];
    if (g > 3 ? c : 0) o[g] = 3;
}
