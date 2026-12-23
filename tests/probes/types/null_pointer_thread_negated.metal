// EXPECT: valid
// MSL 4: !p, p == nullptr and &x == 0 negate true for a thread pointer.
// DISASM-MATCH: OpLogicalNot %bool %true(_[0-9]+)?
// DISASM-NO-MATCH: OpLogicalNot %bool %[0-9]+
// DISASM-NO-MATCH: OpLogicalNot %bool %false
// DISASM-NOT: OpConvertPtrToU
kernel void null_pointer_thread_negated(device uint *o [[buffer(0)]], constant uint *c [[buffer(1)]], uint g [[thread_position_in_grid]])
{
    uint a[2] = { 1, 2 };
    uint x = 3;
    thread uint *p = a;
    o[0] = uint(!p);
    o[1] = uint(p == nullptr);
    o[2] = uint(&x == 0);
    o[3] = uint(!a);
}
