// EXPECT: valid
// MSL 4: thread and threadgroup pointers name variables, so a pointer, an array or &x is true.
// DISASM-NOT: OpConvertPtrToU
kernel void null_pointer_thread_never_null(device uint *o [[buffer(0)]], constant uint *c [[buffer(1)]], uint g [[thread_position_in_grid]])
{
    uint a[2] = { 1, 2 };
    uint m[2][2] = { { 1, 2 }, { 3, 4 } };
    uint x = 3;
    thread uint *p = a;
    if (p && a && &x && m) o[g] = 1;
    if (!p || p == nullptr || &x == 0) o[g] = 2;
    o[g] = bool(p) ? *p : c[0];
}
