// EXPECT: valid
// An assignment to a thread pointer whose value is dropped: a comma's left, a cast to void, the arms of a
// conditional statement and a for's init and increment.
// DISASM: OpStore
kernel void pointer_assignment_value_dropped(device uint *o [[buffer(0)]], uint g [[thread_position_in_grid]])
{
    uint a[2] = { 1, 2 };
    thread uint *p = a;
    p = a, p += 1;
    (void)(p = a);
    static_cast<void>(p += 1);
    g > 1 ? (p = a) : (p = a + 1);
    for (p = a; g < 1; p += 1) { o[g] = *p; break; }
    o[g] = *p;
}
