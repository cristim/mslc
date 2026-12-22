// EXPECT: error the pointer "p" is used as a value, which is not lowered for an assignment to it
// C++17 [expr.ass]: the value of an assignment to a pointer is the pointer, not the element offset mslc keeps.
kernel void pointer_assignment_while_rejected(device uint *o [[buffer(0)]], uint g [[thread_position_in_grid]])
{
    uint a[2] = { 1, 2 };
    thread uint *p = a;
    while ((p -= 0)) { o[g] = 1; break; }
}
