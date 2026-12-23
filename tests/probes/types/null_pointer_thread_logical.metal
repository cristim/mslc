// EXPECT: valid
// C++17 [expr.log.and], [expr.log.or]: a thread pointer, an array and &x are true as either operand.
// DISASM-MATCH: OpBranchConditional %true(_[0-9]+)?
// DISASM-NO-MATCH: OpBranchConditional %[0-9]+
// DISASM-NO-MATCH: OpBranchConditional %false
// DISASM-NO-MATCH: OpPhi %bool %[a-z_0-9]+ %[0-9]+ %[0-9]+
// DISASM-NO-MATCH: %[0-9]+ %false
// DISASM-NOT: OpConvertPtrToU
kernel void null_pointer_thread_logical(device uint *o [[buffer(0)]])
{
    uint a[2] = { 1, 2 };
    uint x = 3;
    thread uint *p = a;
    o[0] = uint(p && a);
    o[1] = uint(&x && p);
    o[2] = uint(a || p);
}
