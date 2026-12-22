// EXPECT: valid
// MSL 4: thread and threadgroup pointers name variables, so a pointer, an array or &x is true.
// DISASM-MATCH: OpSelect %uint %true(_[0-9]+)? %uint_1(_[0-9]+)? %uint_0(_[0-9]+)?
// DISASM-NO-MATCH: OpSelect %uint %[0-9]+
// DISASM-NO-MATCH: OpSelect %uint %false
// DISASM-NOT: OpConvertPtrToU
kernel void null_pointer_thread_never_null(device uint *o [[buffer(0)]], constant uint *c [[buffer(1)]], uint g [[thread_position_in_grid]])
{
    uint a[2] = { 1, 2 };
    uint m[2][2] = { { 1, 2 }, { 3, 4 } };
    uint x = 3;
    thread uint *p = a;
    o[0] = uint(bool(p));
    o[1] = uint(bool(a));
    o[2] = uint(bool(&x));
    o[3] = uint(bool(m));
    o[4] = uint(p != nullptr);
}
