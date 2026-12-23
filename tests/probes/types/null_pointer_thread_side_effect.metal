// EXPECT: valid
// C++17 [expr.post.incr]: p++ as a condition is true and still steps p.
// DISASM-MATCH: OpBranchConditional %true(_[0-9]+)?
// DISASM-MATCH: OpIAdd %int %[0-9]+ %int_1(_[0-9]+)?
// DISASM-NOT: OpConvertPtrToU
kernel void null_pointer_thread_side_effect(device uint *o [[buffer(0)]], constant uint *c [[buffer(1)]], uint g [[thread_position_in_grid]])
{
    uint a[2] = { 5, 6 };
    thread uint *p = a;
    if (p++) o[g] = *p;
}
